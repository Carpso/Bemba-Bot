import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";

const GOOGLE_TRANSLATE_API = "https://translation.googleapis.com/language/translate/v2";

interface ChatRequest {
  message: string;
  user_id: string;
  session_id?: string;
}

interface ChatResponse {
  response: string;
  method: "rule" | "translation" | "dictionary" | "llm";
}

interface DictionaryEntry {
  english: string;
  bemba: string;
  phonetic: string | null;
  part_of_speech: string | null;
  example_english: string | null;
  example_bemba: string | null;
  grammatical_notes: string | null;
  category: string;
}

interface LLMConfig {
  apiKey: string;
  model: string;
  baseUrl: string;
}

async function translateText(
  text: string,
  source: string,
  target: string,
  apiKey: string
): Promise<string> {
  const url = `${GOOGLE_TRANSLATE_API}?q=${encodeURIComponent(text)}&source=${source}&target=${target}&key=${apiKey}`;
  const res = await fetch(url, { method: "POST" });
  if (!res.ok) {
    throw new Error(`Translate failed: ${res.status} ${await res.text()}`);
  }
  const data = await res.json();
  return data.data.translations[0].translatedText;
}

function findMatchingIntent(
  message: string,
  intents: Array<{ intent: string; bemba_response: string; keywords: string[]; priority: number }>
): string | null {
  const lower = message.toLowerCase();

  const sorted = [...intents].sort((a, b) => b.priority - a.priority);

  for (const intent of sorted) {
    for (const keyword of intent.keywords) {
      if (lower.includes(keyword.toLowerCase())) {
        return intent.bemba_response;
      }
    }
  }
  return null;
}

function extractSearchTerm(message: string): string | null {
  const lower = message.toLowerCase().replace(/[?.!,;:]+/g, "").trim();

  const patterns = [
    /(?:define|meaning of|what does|what is|what's|translate|how do you say|how to say|kuti mwalanda|pilibula|mulefwaya ukwishiba)\s+(?:\w+\s+)*['"]?(\w+(?:\s+\w+)?)['"]?/i,
    /^(\w+(?:\s+\w+)?)\s+(?:meaning|definition|translate|mu ciBemba|in bemba|mu English|in english)$/i,
    /(\w+(?:\s+\w+)?)\s*$/,
  ];

  for (const pattern of patterns) {
    const match = lower.match(pattern);
    if (match && match[1]) {
      const word = match[1].trim();
      const skipWords = [
        "define", "meaning", "translate", "what", "how", "you", "the",
        "this", "that", "hello", "hi", "please", "thanks", "help",
        "pilibula", "kuti", "mwalanda", "mulefwaya", "ukwishiba",
        "mu", "ciBemba", "English", "in", "bemba", "english",
      ];
      if (word.length > 1 && !skipWords.includes(word)) {
        return word;
      }
    }
  }
  return null;
}

async function searchDictionary(
  supabase: ReturnType<typeof createClient>,
  message: string
): Promise<{ entry: DictionaryEntry; word: string } | null> {
  const word = extractSearchTerm(message);
  if (!word) return null;

  const { data, error } = await supabase
    .rpc("search_dictionary", { p_query: word })
    .select()
    .limit(1);

  if (error || !data || data.length === 0) return null;

  const entry = data[0] as DictionaryEntry;
  return { entry, word };
}

function formatDictionaryResponse(entry: DictionaryEntry, word: string): string {
  const phonetic = entry.phonetic ? ` (${entry.phonetic})` : "";
  const pos = entry.part_of_speech ? ` [${entry.part_of_speech}]` : "";

  let response = `"${entry.english}"${pos} mu ciBemba ni "${entry.bemba}"${phonetic}.`;

  if (entry.example_english && entry.example_bemba) {
    response += ` Ishibi showilo: "${entry.example_english}" / "${entry.example_bemba}".`;
  }

  if (entry.grammatical_notes) {
    response += ` Ifyabukulu: ${entry.grammatical_notes}.`;
  }

  response += " Bushe mulefwaya ukwishiba fimbi?";
  return response;
}

async function logSuggestion(
  supabase: ReturnType<typeof createClient>,
  userId: string,
  originalMessage: string,
  englishText: string | null,
): Promise<void> {
  try {
    await supabase.from("dictionary_suggestions").insert({
      user_id: userId,
      english: englishText || originalMessage,
      context: originalMessage,
      source: "chat",
      status: "pending",
    }).maybeSingle();
  } catch {
    // silently fail
  }
}

function getLLMConfig(): LLMConfig | null {
  const apiKey = Deno.env.get("LLM_API_KEY");
  if (!apiKey) return null;
  return {
    apiKey,
    model: Deno.env.get("LLM_MODEL") || "gpt-4o-mini",
    baseUrl: Deno.env.get("LLM_BASE_URL") || "https://api.openai.com/v1",
  };
}

async function buildConversationHistory(
  supabase: ReturnType<typeof createClient>,
  userId: string,
  sessionId: string,
  maxMessages: number = 6,
): Promise<Array<{ role: string; content: string }>> {
  try {
    const { data: logs } = await supabase
      .from("chatbot_logs")
      .select("user_message, bot_response, created_at")
      .eq("user_id", userId)
      .eq("session_id", sessionId)
      .order("created_at", { ascending: false })
      .limit(maxMessages);

    if (!logs || logs.length === 0) return [];

    const history: Array<{ role: string; content: string }> = [];
    for (const log of logs.reverse()) {
      history.push({ role: "user", content: log.user_message });
      history.push({ role: "assistant", content: log.bot_response });
    }
    return history;
  } catch {
    return [];
  }
}

async function callLLM(
  config: LLMConfig,
  systemPrompt: string,
  messages: Array<{ role: string; content: string }>,
): Promise<string> {
  const body = {
    model: config.model,
    messages: [
      { role: "system", content: systemPrompt },
      ...messages,
    ],
    temperature: 0.7,
    max_tokens: 500,
  };

  const res = await fetch(`${config.baseUrl}/chat/completions`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "Authorization": `Bearer ${config.apiKey}`,
    },
    body: JSON.stringify(body),
  });

  if (!res.ok) {
    const err = await res.text();
    throw new Error(`LLM error (${res.status}): ${err}`);
  }

  const data = await res.json();
  return data.choices[0].message.content.trim();
}

function buildSystemPrompt(dictionaryEntries: DictionaryEntry[]): string {
  const dictContext = dictionaryEntries.length > 0
    ? `\n\nHere is the curated Bemba-English dictionary you can reference:\n${
        dictionaryEntries.map((e) =>
          `- ${e.english} → ${e.bemba}${e.phonetic ? ` (${e.phonetic})` : ""}${e.part_of_speech ? ` [${e.part_of_speech}]` : ""}${e.grammaticalNotes ? ` — ${e.grammaticalNotes}` : ""}`
        ).join("\n")
      }`
    : "";

  return `You are BembaBot, a friendly bilingual assistant that speaks English and iciBemba (Bemba). You help users learn, translate, and understand the Bemba language.

RULES:
1. Respond in the same language the user wrote in. If they write in Bemba, reply in Bemba. If English, reply in English. If mixed, use both.
2. Keep responses warm, helpful, and concise (2-4 sentences).
3. When translating, always give the translation first, then explain briefly if helpful.
4. If the user asks about a word, provide its translation, pronunciation, and a short example sentence.
5. Encourage users to learn more Bemba phrases.
6. If you don't know something, say so honestly rather than making it up.${dictContext}

Remember: you are both a dictionary assistant and a friendly conversation partner.` ;
}

async function getDictionaryContext(
  supabase: ReturnType<typeof createClient>,
  message: string,
  limit: number = 15,
): Promise<DictionaryEntry[]> {
  try {
    const words = message.toLowerCase().split(/\s+/).filter((w) => w.length > 2);
    if (words.length === 0) return [];

    for (const word of words.slice(0, 3)) {
      const { data } = await supabase
        .rpc("search_dictionary", { p_query: word })
        .select()
        .limit(limit);
      if (data && data.length > 0) {
        return data as DictionaryEntry[];
      }
    }
    return [];
  } catch {
    return [];
  }
}

serve(async (req: Request) => {
  if (req.method !== "POST") {
    return new Response(JSON.stringify({ error: "Method not allowed" }), {
      status: 405,
      headers: { "Content-Type": "application/json" },
    });
  }

  const startTime = performance.now();

  try {
    const { message, user_id, session_id }: ChatRequest = await req.json();
    const currentSessionId = session_id || crypto.randomUUID();

    if (!message || !user_id) {
      return new Response(
        JSON.stringify({ error: "message and user_id are required" }),
        { status: 400, headers: { "Content-Type": "application/json" } }
      );
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const supabaseKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const googleApiKey = Deno.env.get("GOOGLE_TRANSLATE_API_KEY");

    const supabase = createClient(supabaseUrl, supabaseKey);

    const { data: intents, error: intentError } = await supabase
      .from("chatbot_intents")
      .select("intent, bemba_response, keywords, priority");

    if (intentError) {
      throw new Error(`Failed to fetch intents: ${intentError.message}`);
    }

    let response: string;
    let method: "rule" | "translation" | "dictionary" | "llm";

    const matched = findMatchingIntent(message, intents || []);
    if (matched) {
      response = matched;
      method = "rule";
    } else {
      const dictMatch = await searchDictionary(supabase, message);
      if (dictMatch) {
        response = formatDictionaryResponse(dictMatch.entry, dictMatch.word);
        method = "dictionary";
      } else {
        const llmConfig = getLLMConfig();
        if (llmConfig) {
          const [history, dictionaryContext] = await Promise.all([
            buildConversationHistory(supabase, user_id, currentSessionId),
            getDictionaryContext(supabase, message),
          ]);

          const systemPrompt = buildSystemPrompt(dictionaryContext);
          const conversation = history.concat([
            { role: "user", content: message },
          ]);

          try {
            response = await callLLM(llmConfig, systemPrompt, conversation);
            method = "llm";
          } catch (llmError) {
            // LLM failed — fall back to translation
            if (googleApiKey) {
              const englishText = await translateText(message, "bem", "en", googleApiKey);
              const fallbackEnglish = generateFallbackResponse(englishText);
              response = await translateText(fallbackEnglish, "en", "bem", googleApiKey);
              method = "translation";
              await logSuggestion(supabase, user_id, message, englishText);
            } else {
              response = getBembaFallback();
              method = "translation";
              await logSuggestion(supabase, user_id, message, null);
            }
          }
        } else if (googleApiKey) {
          const englishText = await translateText(message, "bem", "en", googleApiKey);

          const englishIntents = intents?.map((i) => ({
            ...i,
            keywords: i.keywords.map((k) => k.toLowerCase()),
          })) || [];

          const englishMatch = findMatchingIntent(englishText, englishIntents as any);

          if (englishMatch) {
            response = englishMatch;
            method = "rule";
          } else {
            const fallbackEnglish = generateFallbackResponse(englishText);
            response = await translateText(fallbackEnglish, "en", "bem", googleApiKey);
            method = "translation";
            await logSuggestion(supabase, user_id, message, englishText);
          }
        } else {
          response = getBembaFallback();
          method = "translation";
          await logSuggestion(supabase, user_id, message, null);
        }
      }
    }

    const latencyMs = Math.round(performance.now() - startTime);

    await supabase.from("chatbot_logs").insert({
      user_id,
      session_id: currentSessionId,
      user_message: message,
      bot_response: response,
      method,
      latency_ms: latencyMs,
    }).maybeSingle();

    return new Response(JSON.stringify({ response, method }), {
      headers: { "Content-Type": "application/json" },
    });
  } catch (error) {
    const message = error instanceof Error ? error.message : "Unknown error";
    return new Response(
      JSON.stringify({
        error: message,
        response:
          "Njelelwa, nalibeleka. Napauleni panono. (Sorry, I'm having trouble. Please try again.)",
      }),
      { status: 200, headers: { "Content-Type": "application/json" } }
    );
  }
});

function generateFallbackResponse(englishText: string): string {
  const lower = englishText.toLowerCase();

  if (lower.includes("how are you") || lower.includes("how's it")) {
    return "I'm doing well, thank you for asking! How can I help you today?";
  }
  if (lower.includes("thank")) {
    return "You're very welcome! Is there anything else I can help with?";
  }
  if (lower.includes("bye") || lower.includes("goodbye") || lower.includes("see you")) {
    return "Goodbye! Have a blessed day. Feel free to come back anytime.";
  }
  if (lower.includes("help") || lower.includes("what can you do")) {
    return "I can help with greetings, answering questions about church, giving, events, Bible verses, and common Bemba phrases. What would you like to know?";
  }
  if (lower.includes("bible") || lower.includes("verse") || lower.includes("scripture")) {
    return "The Bible is God's word. 'For God so loved the world that he gave his one and only Son' - John 3:16. Would you like a specific verse?";
  }
  if (lower.includes("pray") || lower.includes("prayer")) {
    return "Prayer is powerful. Take a moment to speak to God from your heart. He is always listening. Would you like me to pray with you?";
  }
  if (lower.includes("name")) {
    return "I'm BembaBot, your friendly assistant! I speak Bemba and English. What's your name?";
  }
  if (lower.includes("church") || lower.includes("service") || lower.includes("sunday")) {
    return "Church services are usually held on Sundays. Times vary by congregation. Would you like to know about a specific church?";
  }
  if (lower.includes("give") || lower.includes("tithe") || lower.includes("offering")) {
    return "Giving is a blessing. You can give through the church offering during service or through mobile money. Would you like more details?";
  }
  if (lower.includes("love") || lower.includes("god")) {
    return "God loves you very much! 'We love because he first loved us' - 1 John 4:19. Is there anything specific about faith you'd like to discuss?";
  }
  if (lower.includes("learn") || lower.includes("speak") || lower.includes("bemba")) {
    return "Learning Bemba is wonderful! I can help with common phrases. Try asking me 'How do you say...' something in Bemba!";
  }

  const templates = [
    "Thank you for your message! I'm still learning and will get better at answering. Could you please ask in a different way?",
    "That's an interesting question! I'm adding it to my knowledge base. For now, could you rephrase it?",
    "I appreciate you chatting with me! I'm not sure I understood fully. Can you try asking differently?",
  ];

  return templates[Math.floor(Math.random() * templates.length)];
}

function getBembaFallback(): string {
  const bembaFallbacks = [
    "Njelelwa, nshishiba ifyo mulefwaya. Napapeni mwipusheni fimbi nangu mwalanda mu English. Nalefwaya ukumwafwa!",
    "Natotela pa kundepusha! Nshishiba icakula cilandwa. Kuti mwipusha fimbi?",
    "Njelelwa, nshilufya ifyo. Napapeni mwipusheni mu English nangu mwapela amashiwi yandi. Nkuti ndekwafwa!",
    "Nshilufya ici. Napapeni mwipusheni icimbi icimbi nangu mwalanda ukulumbanya ifyo mulefwaya.",
  ];
  return bembaFallbacks[Math.floor(Math.random() * bembaFallbacks.length)];
}
