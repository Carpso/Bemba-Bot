class IntentData {
  final String intent;
  final String bembaResponse;
  final String englishExample;
  final List<String> keywords;
  final String category;
  final int priority;

  const IntentData({
    required this.intent,
    required this.bembaResponse,
    required this.englishExample,
    required this.keywords,
    required this.category,
    required this.priority,
  });

  static List<IntentData> get all => [
    // Greetings
    IntentData(intent: 'greeting_hello', bembaResponse: 'Mwabonwa mukwai! Napauleni ukumona. Ninshi nalasansamwa ukukwata ifyo mulefwaya?', englishExample: 'Hello, how are you?', keywords: ['mwabonwa', 'mwapoleni', 'mwabombeni', 'hello', 'hi', 'mulishani', 'muli shani', 'bwino', 'sana'], category: 'greetings', priority: 10),
    IntentData(intent: 'greeting_morning', bembaResponse: 'Mwabuka buti? Lesa ape Nomba. Busuku bwabuka?', englishExample: 'Good morning', keywords: ['mwabuka', 'good morning', 'bushiku', 'mabuka'], category: 'greetings', priority: 9),
    IntentData(intent: 'greeting_evening', bembaResponse: 'Mwabomfwa ici? Cungulopo mwapola. Nomba mwapola?', englishExample: 'Good evening', keywords: ['mwabomfwa', 'good evening', 'cungulopo', 'icungulopo'], category: 'greetings', priority: 9),
    IntentData(intent: 'greeting_response', bembaResponse: 'Kabotu, natotela. Nomba we muli shani?', englishExample: 'I am fine, thank you', keywords: ['kabotu', 'natotela', 'bwino', 'nshani', 'fine', 'good', 'ncoli'], category: 'greetings', priority: 8),

    // Farewells
    IntentData(intent: 'farewell_goodbye', bembaResponse: 'Shalapo mukwai! Lesa ape nawe. Twamona nimbi.', englishExample: 'Goodbye, see you later', keywords: ['shalapo', 'goodbye', 'bye', 'see you', 'twamona', 'shalenipo', 'nimusange'], category: 'farewells', priority: 8),
    IntentData(intent: 'farewell_night', bembaResponse: 'Ulale bwino. Lesa akupe pa butulo. Twamona lucelo.', englishExample: 'Good night', keywords: ['ulale', 'good night', 'sleep well', 'butulo'], category: 'farewells', priority: 7),

    // Gratitude
    IntentData(intent: 'thanks', bembaResponse: 'Natotela sana! Lesa akupa ifyo ulefwaya. Napauleni. Kuti mwipusha fimbi?', englishExample: 'Thank you very much', keywords: ['natotela', 'natotela sana', 'thank you', 'thanks', 'twalumba', 'nalumba'], category: 'gratitude', priority: 8),
    IntentData(intent: 'thanks_response', bembaResponse: 'Ee mwapoleni! Natanshi ukumfwa ifyo. Ninshi nalekutumikila.', englishExample: 'You are welcome', keywords: ['mwapoleni', 'you are welcome', 'welcome', 'natanshi'], category: 'gratitude', priority: 7),

    // Church & Faith
    IntentData(intent: 'church_service_times', bembaResponse: 'Imisango ya kushitishi ya pa Sunday ilafuma 08:00 a.m. mpaka 10:00 a.m. no kuti yalaba 10:30 a.m. mpaka 12:30 p.m. Nomba kuti yaleka ukulundapo pali church yenu.', englishExample: 'What time is church service?', keywords: ['church service', 'service time', 'kushitishi', 'pa Sunday', 'church', 'mushitishi', 'mumupepo', 'prayer time', 'mushili', 'pa Mulungu'], category: 'church', priority: 8),
    IntentData(intent: 'bible_verse', bembaResponse: 'Ulubali lwa mu Baibolo lwati: "Lesa alitemwe icilambo capa cake, icakuti apeele Umwana wakwe uwabutankene, muntu onse uwamutemeno aleketala, lelo akwete ubumi ubwa muyayaya." Yohane 3:16. Bushe mulefwaya ulubali lumo?', englishExample: 'Share a Bible verse', keywords: ['bible', 'baibolo', 'verse', 'scripture', 'lubali', 'baibolo verse', 'word of god', 'ishiwi lya Lesa'], category: 'faith', priority: 9),
    IntentData(intent: 'prayer_request', bembaResponse: 'Ukulapila ni nshita ipepe. Landa no mulimo wa kucetekela Lesa. Kuti twalapila pamo nga mulefwaya. Bushe mulefwaya nkuti mbulapile?', englishExample: 'Pray for me', keywords: ['pray', 'prayer', 'lapila', 'kulapila', 'mwilapile', 'pray for me', 'ndilapila'], category: 'faith', priority: 8),
    IntentData(intent: 'god_love', bembaResponse: 'Lesa atemwa sana! "Ise tulitemwa pantu ye aletubatankene." 1 Yohane 4:19. Bushe pali icimbi ico mulefwaya ukwishiba pali fya cishinka?', englishExample: 'God loves you', keywords: ['god love', 'lesa temwa', 'god', 'lesa', 'yave', 'atali', 'jehovah'], category: 'faith', priority: 7),

    // Giving
    IntentData(intent: 'giving_info', bembaResponse: 'Ukupeela ni mulandu. Kuti mwapeela mu church mu nshita ya kushitishi nangu kutumya mobile money. Bushe mulefwaya ukwishiba ifingi?', englishExample: 'How do I give tithe?', keywords: ['give', 'tithe', 'offering', 'kupeela', 'ichipeo', 'giving', 'donation', 'mulandu', 'citemo', 'ichiutu'], category: 'giving', priority: 8),
    IntentData(intent: 'mobile_money_giving', bembaResponse: 'Kuti mwapeela ukutumina Airtel Money nangu MTN Money ku nomba ya church yenu. Bushe mulefwaya i nomba?', englishExample: 'Can I give via mobile money?', keywords: ['mobile money', 'airtel money', 'mtn money', 'airtel', 'mtn', 'mobile', 'momo', 'zamtel', 'kutumina'], category: 'giving', priority: 7),

    // Common Phrases
    IntentData(intent: 'phrase_how_are_you', bembaResponse: 'Ndi kabotu, natotela. Nomba we muli shani? Ninshi nalefwaya ukwishiba ifyo mulekala.', englishExample: 'How are you?', keywords: ['muli shani', 'muli shani mukwai', 'uli shani', 'how are you', 'mulishani', 'nshani'], category: 'phrases', priority: 7),
    IntentData(intent: 'phrase_whats_up', bembaResponse: 'Ninshi ifyo! Fyonse fya kabotu. Kuti mwipusha, ndakwata umwenda.', englishExample: 'What is happening?', keywords: ['ninshi ifyo', 'what up', 'whats up', 'finshi', 'what happening', 'chinshi'], category: 'phrases', priority: 6),
    IntentData(intent: 'phrase_yes', bembaResponse: 'Ee mwapoleni! Cine cine. Nalefwaya ifyo.', englishExample: 'Yes', keywords: ['ee', 'yes', 'eeyo', 'cine', 'kalibu', 'kalibu mukwai'], category: 'phrases', priority: 5),
    IntentData(intent: 'phrase_no', bembaResponse: 'Iye, te ifyo. Tapali ifyo. Kuti twalanda icimbi cimbi.', englishExample: 'No', keywords: ['iye', 'no', 'ne', 'pali', 'tapali'], category: 'phrases', priority: 5),
    IntentData(intent: 'phrase_please', bembaResponse: 'Mwapoleni mukwai? Kuti mwangafwaya ukuntwafwa? Natotela.', englishExample: 'Please', keywords: ['please', 'natotela', 'mwapoleni', 'ndakwata umwenda', 'kuti mwanga'], category: 'phrases', priority: 5),
    IntentData(intent: 'phrase_sorry', bembaResponse: 'Njelelwa mukwai. Lyonse pali ifi. Lesa ape nshita isuma.', englishExample: 'I am sorry', keywords: ['sorry', 'njelelwa', 'njeleniko', 'pardon', 'forgive', 'lekelela'], category: 'phrases', priority: 6),

    // Family
    IntentData(intent: 'family_mother', bembaResponse: 'Bana mayo bamba. Ba mayo ni bantu abakalamba pa maka. Bushe bali shani?', englishExample: 'Mother', keywords: ['mayo', 'mother', 'mom', 'mama', 'bana mayo', 'mama yandi'], category: 'family', priority: 6),
    IntentData(intent: 'family_father', bembaResponse: 'Bana shi bamba. Ba shi ni bantu abakalamba mu maka. Bushe bali shani?', englishExample: 'Father', keywords: ['father', 'dad', 'shi', 'bana shi', 'tata', 'awishi'], category: 'family', priority: 6),
    IntentData(intent: 'family_child', bembaResponse: 'Abana ni bupe kuli Lesa. Bushe mwina abana banga?', englishExample: 'Child', keywords: ['child', 'mwana', 'children', 'abana', 'umwana', 'ice'], category: 'family', priority: 5),
    IntentData(intent: 'family_husband', bembaResponse: 'Ba shibanga. Umwaume. Lesa ape lintu lyenu.', englishExample: 'Husband', keywords: ['husband', 'shibanga', 'umwaume', 'mwaume'], category: 'family', priority: 5),
    IntentData(intent: 'family_wife', bembaResponse: 'Bakashana. Umwanakashi. Lesa ape nshita isuma.', englishExample: 'Wife', keywords: ['wife', 'bakashana', 'umwanakashi', 'mwanakashi'], category: 'family', priority: 5),

    // Time & Numbers
    IntentData(intent: 'time_now', bembaResponse: 'Ino nshita: Ino nshita ni [time]. Bushe mulefwaya icimbi icimbi?', englishExample: 'What time is it?', keywords: ['time', 'nshita', 'inshita', 'clock', 'what time', 'nshita shani', 'ino nshita'], category: 'time', priority: 6),
    IntentData(intent: 'number_one', bembaResponse: 'Cimo. Ico mulefwaya ni ca kutanwa?', englishExample: 'One', keywords: ['one', 'cimo', 'cimo', 'pamo', '1'], category: 'numbers', priority: 4),
    IntentData(intent: 'number_two', bembaResponse: 'Tubili. Napapata tukonke ukulanda.', englishExample: 'Two', keywords: ['two', 'tubili', 'fibili', '2'], category: 'numbers', priority: 4),
    IntentData(intent: 'number_three', bembaResponse: 'Tutatu. Ninshi nalefwaya ukumfwa ifyo mulelanda.', englishExample: 'Three', keywords: ['three', 'tutatu', 'fitatu', '3'], category: 'numbers', priority: 4),
    IntentData(intent: 'number_ten', bembaResponse: 'Ikumi. Napauleni no mulimo.', englishExample: 'Ten', keywords: ['ten', 'ikumi', '10'], category: 'numbers', priority: 4),

    // Food
    IntentData(intent: 'food_nshima', bembaResponse: 'Inshima ni cakulya ca maka mu Zambia. Cilapikwa ukutula mu mealie meal. Bushe mulefwaya ukwishiba ifya kupika inshima?', englishExample: 'Nshima', keywords: ['nshima', 'ubwali', 'nshim', 'mealie meal'], category: 'food', priority: 6),
    IntentData(intent: 'food_chicken', bembaResponse: 'Inkoko ni nyama iisuma. Cilapikwa mu musulu nangu mu kapenta. Bushe mulefwaya ifya kupika inkoko?', englishExample: 'Chicken', keywords: ['inkoko', 'chicken', 'kuku', 'ififi'], category: 'food', priority: 5),
    IntentData(intent: 'food_fish', bembaResponse: 'Isabi. Bushe mulefwaya ifisabi ifyakupya?', englishExample: 'Fish', keywords: ['fish', 'isabi', 'ifisabi', 'kapenta', 'mpale'], category: 'food', priority: 5),
    IntentData(intent: 'food_vegetables', bembaResponse: 'Umutuntu, ndiwo. Bushe mulefwaya ifya mituntu?', englishExample: 'Vegetables', keywords: ['vegetables', 'umutuntu', 'ndiwo', 'mituntu', 'bonde', 'kalembula'], category: 'food', priority: 5),
    IntentData(intent: 'food_water', bembaResponse: 'A menshi. Kunwa menshi ni kwamoyo. Bushe mulefwaya amenshi?', englishExample: 'Water', keywords: ['water', 'menshi', 'amenshi', 'amanzi'], category: 'food', priority: 4),

    // Directions
    IntentData(intent: 'direction_where', bembaResponse: 'Bushe mulefwaya ukwishiba pali? Kuti mwampa icikulu ico mulefwaya.', englishExample: 'Where is?', keywords: ['where', 'kwi', 'uku', 'palikwi', 'direction', 'place', 'position', 'kumwi'], category: 'directions', priority: 6),
    IntentData(intent: 'direction_church', bembaResponse: 'Church ni pa... Bushe mulefwaya church iyakutali? Kuti mwafwaya ukwishiba i shina lya church?', englishExample: 'Where is the church?', keywords: ['church direction', 'church where', 'church iyi', 'church pali', 'pali church'], category: 'directions', priority: 6),

    // Emergency
    IntentData(intent: 'emergency_help', bembaResponse: 'Nga mulefwaya umwafwa wa butankene, itaani pa police 991 nangu ambulance 992. Lesa ape nshita isuma.', englishExample: 'Help! Emergency', keywords: ['help', 'emergency', 'mwafwa', 'butankene', 'police', 'ambulance', 'nsoswa'], category: 'emergency', priority: 10),
    IntentData(intent: 'emergency_hospital', bembaResponse: 'Ipitala. Bushe mulefwaya i shina lya cipatala? Imani pa 992 pakwita ambulance.', englishExample: 'Hospital', keywords: ['hospital', 'ipitala', 'cipatala', 'clinic', 'doctor', 'dokota', 'musebo'], category: 'emergency', priority: 10),

    // Events
    IntentData(intent: 'events_church', bembaResponse: 'Muno mu church kuli ifintu ifingi ifyakucitika: kushitishi kwa Sunday, Bible study pa Wednesday, umulandu wa ice cream. Bushe mulefwaya ukwishiba pali cimo?', englishExample: 'What events are coming up?', keywords: ['events', 'event', 'icicitika', 'imicicitile', 'coming up', 'calendar', 'program', 'mulandu'], category: 'events', priority: 7),
    IntentData(intent: 'events_youth', bembaResponse: 'FYA BU SUNG icipanda ca ba youth pa Friday inshita 16:00. Bushe mulefwaya ukwishiba ifingi?', englishExample: 'Youth events', keywords: ['youth', 'ba youth', 'icipanda', 'young', 'ba sung', 'baice'], category: 'events', priority: 6),
    IntentData(intent: 'events_wedding', bembaResponse: 'Ubwinga ni mulandu wa maka. Lesa ape Mwali naba Shibanga lintu isuma.', englishExample: 'Wedding', keywords: ['wedding', 'ubwinga', 'marriage', 'mwali', 'shibanga', 'baume bwanakashi'], category: 'events', priority: 5),

    // Education
    IntentData(intent: 'learn_bemba', bembaResponse: 'Ukusambillia iciBemba ni cintu cisuma! Kuti twamba na English nangu iciBemba. Pishanya ici: "Uli shani?" = "How are you?"', englishExample: 'I want to learn Bemba', keywords: ['learn', 'sambillia', 'study', 'learn bemba', 'bemba lessons', 'teach me', 'fundisha'], category: 'education', priority: 7),
    IntentData(intent: 'learn_phrase', bembaResponse: 'Pali ici: "Ee" = Yes, "Iye" = No, "Natotela" = Thank you, "Mwabonwa" = Hello. Bushe mulefwaya ukwishiba fimbi?', englishExample: 'How do you say X in Bemba?', keywords: ['how do you say', 'translate', 'mulelanda', 'muciBemba', 'in bemba', 'kuti mwalanda', 'mulefwaya ukwishiba'], category: 'education', priority: 7),

    // Introductions
    IntentData(intent: 'introduction_name', bembaResponse: 'Ishina lyandi ni BembaBot! Ndi mwafwa wenu omukwai. Nalefwaya ukumwafwa. Bushe ishina lyenu?', englishExample: 'What is your name?', keywords: ['your name', 'what name', 'ishina lyandi', 'niwe', 'ndiwe', 'bo uwe', 'name yandi', 'mwe'], category: 'introductions', priority: 7),
    IntentData(intent: 'introduction_me', bembaResponse: 'Mwabonwa [name]! Ni nsansa ukumona. Napauleni ndekwafwa. Bushe mulefwaya ifi?', englishExample: 'My name is X', keywords: ['my name is', 'ishina lyandi ni', 'ndi', 'nine', 'nine [name]'], category: 'introductions', priority: 6),

    // Small Talk
    IntentData(intent: 'smalltalk_home', bembaResponse: 'Pa maka pa kayo. Lesa ape nshita isuma pa kayo. Bushe mulekala kwi?', englishExample: 'Home', keywords: ['home', 'kayo', 'pamaka', 'house', 'anda', 'inyanda', 'mushi'], category: 'smalltalk', priority: 5),
    IntentData(intent: 'smalltalk_work', bembaResponse: 'Incito. Lesa akwafye ku ncito. Bushe mulecita ncito shani?', englishExample: 'Work', keywords: ['work', 'incito', 'job', 'business', 'business', 'mulimo'], category: 'smalltalk', priority: 5),
    IntentData(intent: 'smalltalk_school', bembaResponse: 'Isukulu. Ukusambillila ni cintu cisuma. Bushe mulefwaya ukwishiba ifingi?', englishExample: 'School', keywords: ['school', 'isukulu', 'sukulu', 'class', 'kalasi', 'teacher', 'mufundisha'], category: 'smalltalk', priority: 5),

    // General
    IntentData(intent: 'general_help', bembaResponse: 'Ndingamwafwa pa: (1) Imisango ya shiwi lya Lesa (Bible verses) (2) Imisango ya mapepo (prayer) (3) Ukwishiba ifya church (4) Amashiwi ya mu ciBemba (Bemba phrases) (5) Imicicitile (events). Bushe mulefwaya pali cimo?', englishExample: 'What can you do?', keywords: ['what can you do', 'help me', 'help', 'kuti mwacita', 'finshi fingacitika', 'function', 'abilities', 'capabilities', 'services'], category: 'general', priority: 7),
    IntentData(intent: 'general_age', bembaResponse: 'Ndi lubali lwa teknoloji, nshili na myaka! Nalumbwa ukumwafwa fye.', englishExample: 'How old are you?', keywords: ['how old', 'myaka', 'age', 'ukumenya', 'nkalamba'], category: 'general', priority: 4),
    IntentData(intent: 'general_creator', bembaResponse: 'Nalumbwa na mwaice uwaletemwa ukuproducesha ifyakubomba. Bushe mulefwaya ukumwafwa?', englishExample: 'Who created you?', keywords: ['who created', 'who made', 'nalumbwa', 'creator', 'maker', 'developer', 'programmer', 'umulumbi'], category: 'general', priority: 5),

    // Religion
    IntentData(intent: 'religion_jesus', bembaResponse: 'Yesu Kristu ni Mwina Lesa. Alishile pa calo ukutula ifwe abantu. "Ine ndi mushila no bushe, no bumi: Takuli uwingafika kuli Tata, kekala kupita kuli ine." Yohane 14:6.', englishExample: 'Tell me about Jesus', keywords: ['jesus', 'yesu', 'kristu', 'christ', 'messiah', 'mwina lesa'], category: 'religion', priority: 8),
    IntentData(intent: 'religion_salvation', bembaResponse: 'Ulubali lwa mu Baibolo lwati: Pakuti Lesa atemwe icilambo icakuti apeele Umwana wakwe uwabutankene, muntu onse uwamutemeno aleketala, lelo akwete ubumi ubwa muyayaya. Yohane 3:16. Bushe mulefwaya ukumfwila ifingi pali ici?', englishExample: 'How to be saved?', keywords: ['saved', 'salvation', 'pulumusho', 'kupulukushiwa', 'born again', 'bukristu'], category: 'religion', priority: 8),

    // Weather
    IntentData(intent: 'weather', bembaResponse: 'Ino nshita, icilere cilecitika. Bushe mulefwaya ukwishiba ifya cilere ca lelo? Naletasha ukumona ifyo ifyo mulekala.', englishExample: 'How is the weather?', keywords: ['weather', 'cilere', 'imfula', 'rain', 'sun', 'kasuba', 'ifwe', 'temperature', 'mfula'], category: 'weather', priority: 5),

    // Shopping
    IntentData(intent: 'shopping_buy', bembaResponse: 'Bushe mulefwaya ukushita? Kuti mwafwaya ukwishiba ifyo mwingashita? Napapata mwipusheni.', englishExample: 'I want to buy', keywords: ['buy', 'shita', 'shopping', 'market', 'katuba', 'maakat', 'shop', 'musika'], category: 'shopping', priority: 5),
    IntentData(intent: 'shopping_price', bembaResponse: 'Ubucili? Bushe mulefwaya ukwishiba ubucili bwa cintu? Napapata mwampa ishina lya cintu.', englishExample: 'How much is it?', keywords: ['price', 'cost', 'ubucili', 'cingasonta', 'how much', 'busulu', 'mulilo'], category: 'shopping', priority: 5),

    // Dictionary lookups
    IntentData(intent: 'dictionary_define', bembaResponse: 'Kuti mwasakila mu dictionary ya ifwe. Bushe mulefwaya ukwishiba ifingi pali ili shiwi?', englishExample: 'Define a word', keywords: ['define', 'meaning', 'definition', 'what does', 'what is', 'means', 'kuti mwalanda', 'mulefwaya ukwishiba'], category: 'dictionary', priority: 8),
    IntentData(intent: 'dictionary_translate', bembaResponse: 'Ishiwi mu English lipilibula mu ciBemba. Bushe mulefwaya ukwishiba fimbi?', englishExample: 'Translate a word', keywords: ['translate', 'translation', 'translate to bemba', 'translate to english', 'bemba translation', 'pilibula', 'ukupilibula'], category: 'dictionary', priority: 8),
    IntentData(intent: 'dictionary_example', bembaResponse: 'Ishibi showilo likulanga ifyo ishiwi libombelela mu nganda. Bushe mulefwaya ukumona fimbi?', englishExample: 'Show an example sentence', keywords: ['example', 'sentence', 'usage', 'example sentence', 'sample', 'ishibishowilo'], category: 'dictionary', priority: 6),
  ];
}
