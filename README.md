# BembaBot — English–Bemba Dictionary & Chatbot

An open-source Flutter chatbot and translation tool for English and **Bemba** (iciBemba), one of Zambia's most widely spoken languages. Powered by AI intent matching, Supabase, and Google Translate.

## Features

- **Bilingual Chat** — Conversational interface that understands and responds in Bemba
- **Dictionary** — Intent-backed word and phrase lookup with Bemba ↔ English translations
- **Translator** — Sentence and phrase translation via Google Translate API fallback
- **Smart Matching** — Rule-based keyword intent engine with 50+ curated intents
- **Usage Examples** — Contextual sample sentences for common phrases
- **Grammatical Notes** — Built into intent responses to help learners
- **Pronunciation Guides** — Phonetic-friendly Bemba responses in every intent
- **Daily Free Tier** — 20 messages/day free; 7-day trial with unlimited access
- **Offline History** — Chat persistence via SharedPreferences

## Goals

- Promote learning and usage of Bemba (iciBemba)
- Provide a reliable resource for translators, students, educators, and linguists
- Encourage community collaboration to expand the dictionary and intent catalog

## Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | Flutter (Dart) + Riverpod + GoRouter |
| Backend | Supabase (PostgreSQL, Auth, Edge Functions) |
| State Management | Riverpod (`StateNotifier`) |
| Routing | GoRouter (3 routes: onboarding, chat, subscription) |
| Persistence | SharedPreferences (local), Supabase (remote) |
| Chat Engine | Deno Edge Function with keyword-intent matching |
| Translation | Google Translate Cloud API (fallback) |
| Monetization | In-app purchase (Google Play — stubbed) |
| UI Theme | Material 3 — Green/Gold/Warm Beige + Poppins font |

## Architecture

```
lib/
├── main.dart                      # Entry point, Supabase init, ProviderScope
├── app.dart                       # MaterialApp.router
├── core/
│   ├── config/env.dart            # Supabase URL & keys, limits
│   ├── router/app_router.dart     # /onboarding → /chat → /subscription
│   └── theme/app_theme.dart       # Material 3 green/gold theme
└── features/
    ├── chat/
    │   ├── data/
    │   │   ├── models/chat_message.dart
    │   │   ├── chat_repository.dart       # SharedPreferences
    │   │   └── chatbot_service.dart       # Supabase SDK + Edge Function
    │   ├── providers/chat_provider.dart   # StateNotifier + ChatState
    │   └── presentation/
    │       ├── screens/chat_screen.dart
    │       └── widgets/
    │           ├── chat_input.dart
    │           ├── message_bubble.dart
    │           └── quick_replies.dart
    ├── onboarding/
    │   └── presentation/screens/onboarding_screen.dart  # 3-page carousel
    └── subscription/
        ├── data/subscription_service.dart  # in_app_purchase + Supabase
        └── presentation/screens/subscription_screen.dart

supabase/
├── config.toml
├── functions/chatbot/index.ts     # Deno Edge Function (intent matching + translate)
└── migrations/
    ├── 202607150001_create_chatbot_tables.sql   # intents, logs, profiles, subscriptions
    └── 202607150002_seed_intents.sql            # 50+ Bemba intents
```

## Chat Engine (Edge Function)

The `supabase/functions/chatbot` Deno function processes messages in three stages:

1. **Direct keyword match** — Scans `chatbot_intents` by priority; returns Bemba response on first keyword hit
2. **Translate & retry** — If no match, translates Bemba → English via Google Translate, then retries matching
3. **Fallback** — Returns a random Bemba fallback message if still unmatched

All interactions are logged to `chatbot_logs` with latency tracking.

## Database Schema

| Table | Purpose |
|-------|---------|
| `chatbot_intents` | Bemba intent catalog — keywords, responses, categories, priority |
| `chatbot_logs` | Message logs with user/bot messages, method, latency, ratings |
| `user_profiles` | User settings, subscription tier, daily usage counters |
| `subscriptions` | IAP purchase records (product ID, token, expiry) |

## Getting Started

### Prerequisites

- Flutter SDK ^3.9.0
- Supabase CLI (for deploying Edge Functions & migrations)
- A Supabase project with the `chatbot` Edge Function deployed

### Setup

```bash
git clone https://github.com/broosaction/bemba.git
cd bemba

# Install Flutter dependencies
flutter pub get

# Set up environment
cp .env.example .env
# Edit .env with your Supabase credentials and Google Translate API key

# Run the app
flutter run
```

### Supabase Setup

```bash
# Link your project
supabase link --project-ref <your-ref>

# Run migrations
supabase migration up

# Deploy Edge Function
supabase functions deploy chatbot
```

## Contributing

We welcome contributions from developers, linguists, translators, and anyone passionate about language. Areas to contribute:

- **Dictionary entries** — Add new intents, keywords, and translations to the seed migration
- **Edge Function** — Improve matching logic, add more languages, integrate LLMs
- **UI/UX** — Dictionary browse mode, search, pronunciation audio
- **Phonetics** — Add IPA or Bemba phonetic transcriptions
- **Grammar** — Expand grammatical notes in intent responses

## License

MIT License — see [LICENSE](LICENSE) for details.

## Contact

- Open an [issue](https://github.com/broosaction/bemba/issues) or pull request
- Email: hi@broosaction.com
