-- Seed 50+ Bemba chatbot intents
insert into chatbot_intents (intent, bemba_response, english_example, keywords, category, priority) values

-- Greetings
('greeting_hello', 'Mwabonwa mukwai! Napauleni ukumona. Ninshi nalasansamwa ukukwata ifyo mulefwaya?', 'Hello, how are you?', array['mwabonwa', 'mwapoleni', 'mwabombeni', 'hello', 'hi', 'mulishani', 'muli shani', 'bwino', 'sana'], 'greetings', 10),
('greeting_morning', 'Mwabuka buti? Lesa ape Nomba. Busuku bwabuka?', 'Good morning', array['mwabuka', 'good morning', 'bushiku', 'mabuka'], 'greetings', 9),
('greeting_evening', 'Mwabomfwa ici? Cungulopo mwapola. Nomba mwapola?', 'Good evening', array['mwabomfwa', 'good evening', 'cungulopo', 'icungulopo'], 'greetings', 9),
('greeting_response', 'Kabotu, natotela. Nomba we muli shani?', 'I am fine, thank you', array['kabotu', 'natotela', 'bwino', 'nshani', 'fine', 'good', 'ncoli'], 'greetings', 8),

-- Farewells
('farewell_goodbye', 'Shalapo mukwai! Lesa ape nawe. Twamona nimbi.', 'Goodbye, see you later', array['shalapo', 'goodbye', 'bye', 'see you', 'twamona', 'shalenipo', 'nimusange'], 'farewells', 8),
('farewell_night', 'Ulale bwino. Lesa akupe pa butulo. Twamona lucelo.', 'Good night', array['ulale', 'good night', 'sleep well', 'butulo'], 'farewells', 7),

-- Gratitude
('thanks', 'Natotela sana! Lesa akupa ifyo ulefwaya. Napauleni. Kuti mwipusha fimbi?', 'Thank you very much', array['natotela', 'natotela sana', 'thank you', 'thanks', 'twalumba', 'nalumba'], 'gratitude', 8),
('thanks_response', 'Ee mwapoleni! Natanshi ukumfwa ifyo. Ninshi nalekutumikila.', 'You are welcome', array['mwapoleni', 'you are welcome', 'welcome', 'natanshi'], 'gratitude', 7),

-- Church & Faith
('church_service_times', 'Imisango ya kushitishi ya pa Sunday ilafuma 08:00 a.m. mpaka 10:00 a.m. no kuti yalaba 10:30 a.m. mpaka 12:30 p.m. Nomba kuti yaleka ukulundapo pali church yenu.', 'What time is church service?', array['church service', 'service time', 'kushitishi', 'pa Sunday', 'church', 'mushitishi', 'mumupepo', 'prayer time', 'mushili', 'pa Mulungu'], 'church', 8),
('bible_verse', 'Ulubali lwa mu Baibolo lwati: "Lesa alitemwe icilambo capa cake, icakuti apeele Umwana wakwe uwabutankene, muntu onse uwamutemeno aleketala, lelo akwete ubumi ubwa muyayaya." Yohane 3:16. Bushe mulefwaya ulubali lumo?', 'Share a Bible verse', array['bible', 'baibolo', 'verse', 'scripture', 'lubali', 'baibolo verse', 'word of god', 'ishiwi lya Lesa'], 'faith', 9),
('prayer_request', 'Ukulapila ni nshita ipepe. Landa no mulimo wa kucetekela Lesa. Kuti twalapila pamo nga mulefwaya. Bushe mulefwaya nkuti mbulapile?', 'Pray for me', array['pray', 'prayer', 'lapila', 'kulapila', 'mwilapile', 'pray for me', 'ndilapila'], 'faith', 8),
('god_love', 'Lesa atemwa sana! "Ise tulitemwa pantu ye aletubatankene." 1 Yohane 4:19. Bushe pali icimbi ico mulefwaya ukwishiba pali fya cishinka?', 'God loves you', array['god love', 'lesa temwa', 'god', 'lesa', 'yave', 'atali', 'jehovah'], 'faith', 7),

-- Giving
('giving_info', 'Ukupeela ni mulandu. Kuti mwapeela mu church mu nshita ya kushitishi nangu kutumya mobile money. Bushe mulefwaya ukwishiba ifingi?', 'How do I give tithe?', array['give', 'tithe', 'offering', 'kupeela', 'ichipeo', 'giving', 'donation', 'mulandu', 'citemo', 'ichiutu'], 'giving', 8),
('mobile_money_giving', 'Kuti mwapeela ukutumina Airtel Money nangu MTN Money ku nomba ya church yenu. Bushe mulefwaya i nomba?', 'Can I give via mobile money?', array['mobile money', 'airtel money', 'mtn money', 'airtel', 'mtn', 'mobile', 'momo', 'zamtel', 'kutumina'], 'giving', 7),

-- Common Phrases
('phrase_how_are_you', 'Ndi kabotu, natotela. Nomba we muli shani? Ninshi nalefwaya ukwishiba ifyo mulekala.', 'How are you?', array['muli shani', 'muli shani mukwai', 'uli shani', 'how are you', 'mulishani', 'nshani'], 'phrases', 7),
('phrase_whats_up', 'Ninshi ifyo! Fyonse fya kabotu. Kuti mwipusha, ndakwata umwenda.', 'What is happening?', array['ninshi ifyo', 'what up', 'whats up', 'finshi', 'what happening', 'chinshi'], 'phrases', 6),
('phrase_yes', 'Ee mwapoleni! Cine cine. Nalefwaya ifyo.', 'Yes', array['ee', 'yes', 'eeyo', 'cine', 'kalibu', 'kalibu mukwai'], 'phrases', 5),
('phrase_no', 'Iye, te ifyo. Tapali ifyo. Kuti twalanda icimbi cimbi.', 'No', array['iye', 'no', 'ne', 'pali', 'tapali'], 'phrases', 5),
('phrase_please', 'Mwapoleni mukwai? Kuti mwangafwaya ukuntwafwa? Natotela.', 'Please', array['please', 'natotela', 'mwapoleni', 'ndakwata umwenda', 'kuti mwanga'], 'phrases', 5),
('phrase_sorry', 'Njelelwa mukwai. Lyonse pali ifi. Lesa ape nshita isuma.', 'I am sorry', array['sorry', 'njelelwa', 'njeleniko', 'pardon', 'forgive', 'lekelela'], 'phrases', 6),

-- Family
('family_mother', 'Bana mayo bamba. Ba mayo ni bantu abakalamba pa maka. Bushe bali shani?', 'Mother', array['mayo', 'mother', 'mom', 'mama', 'bana mayo', 'mama yandi'], 'family', 6),
('family_father', 'Bana shi bamba. Ba shi ni bantu abakalamba mu maka. Bushe bali shani?', 'Father', array['father', 'dad', 'shi', 'bana shi', 'tata', 'awishi'], 'family', 6),
('family_child', 'Abana ni bupe kuli Lesa. Bushe mwina abana banga?', 'Child', array['child', 'mwana', 'children', 'abana', 'umwana', 'ice'], 'family', 5),
('family_husband', 'Ba shibanga. Umwaume. Lesa ape lintu lyenu.', 'Husband', array['husband', 'shibanga', 'umwaume', 'mwaume'], 'family', 5),
('family_wife', 'Bakashana. Umwanakashi. Lesa ape nshita isuma.', 'Wife', array['wife', 'bakashana', 'umwanakashi', 'mwanakashi'], 'family', 5),

-- Time & Numbers
('time_now', 'Ino nshita: Ino nshita ni [time]. Bushe mulefwaya icimbi icimbi?', 'What time is it?', array['time', 'nshita', 'inshita', 'clock', 'what time', 'nshita shani', 'ino nshita'], 'time', 6),
('number_one', 'Cimo. Ico mulefwaya ni ca kutanwa?', 'One', array['one', 'cimo', 'cimo', 'pamo', '1'], 'numbers', 4),
('number_two', 'Tubili. Napapata tukonke ukulanda.', 'Two', array['two', 'tubili', 'fibili', '2'], 'numbers', 4),
('number_three', 'Tutatu. Ninshi nalefwaya ukumfwa ifyo mulelanda.', 'Three', array['three', 'tutatu', 'fitatu', '3'], 'numbers', 4),
('number_ten', 'Ikumi. Napauleni no mulimo.', 'Ten', array['ten', 'ikumi', '10'], 'numbers', 4),

-- Food
('food_nshima', 'Inshima ni cakulya ca maka mu Zambia. Cilapikwa ukutula mu mealie meal. Bushe mulefwaya ukwishiba ifya kupika inshima?', 'Nshima', array['nshima', 'ubwali', 'nshim', 'mealie meal'], 'food', 6),
('food_chicken', 'Inkoko ni nyama iisuma. Cilapikwa mu musulu nangu mu kapenta. Bushe mulefwaya ifya kupika inkoko?', 'Chicken', array['inkoko', 'chicken', 'kuku', 'ififi'], 'food', 5),
('food_fish', 'Isabi. Bushe mulefwaya ifisabi ifyakupya?', 'Fish', array['fish', 'isabi', 'ifisabi', 'kapenta', 'mpale'], 'food', 5),
('food_vegetables', 'Umutuntu, ndiwo. Bushe mulefwaya ifya mituntu?', 'Vegetables', array['vegetables', 'umutuntu', 'ndiwo', 'mituntu', 'bonde', 'kalembula'], 'food', 5),
('food_water', 'A menshi. Kunwa menshi ni kwamoyo. Bushe mulefwaya amenshi?', 'Water', array['water', 'menshi', 'amenshi', 'amanzi'], 'food', 4),

-- Directions
('direction_where', 'Bushe mulefwaya ukwishiba pali? Kuti mwampa icikulu ico mulefwaya.', 'Where is?', array['where', 'kwi', 'uku', 'palikwi', 'direction', 'place', 'position', 'kumwi'], 'directions', 6),
('direction_church', 'Church ni pa... Bushe mulefwaya church iyakutali? Kuti mwafwaya ukwishiba i shina lya church?', 'Where is the church?', array['church direction', 'church where', 'church iyi', 'church pali', 'pali church'], 'directions', 6),

-- Emergency
('emergency_help', 'Nga mulefwaya umwafwa wa butankene, itaani pa police 991 nangu ambulance 992. Lesa ape nshita isuma.', 'Help! Emergency', array['help', 'emergency', 'mwafwa', 'butankene', 'police', 'ambulance', 'nsoswa'], 'emergency', 10),
('emergency_hospital', 'Ipitala. Bushe mulefwaya i shina lya cipatala? Imani pa 992 pakwita ambulance.', 'Hospital', array['hospital', 'ipitala', 'cipatala', 'clinic', 'doctor', 'dokota', 'musebo'], 'emergency', 10),

-- Events
('events_church', 'Muno mu church kuli ifintu ifingi ifyakucitika: kushitishi kwa Sunday, Bible study pa Wednesday, umulandu wa ice cream. Bushe mulefwaya ukwishiba pali cimo?', 'What events are coming up?', array['events', 'event', 'icicitika', 'imicicitile', 'coming up', 'calendar', 'program', 'mulandu'], 'events', 7),
('events_youth', 'FYA BU SUNG – icipanda ca ba youth pa Friday inshita 16:00. Bushe mulefwaya ukwishiba ifingi?', 'Youth events', array['youth', 'ba youth', 'icipanda', 'young', 'ba sung', 'baice'], 'events', 6),
('events_wedding', 'Ubwinga ni mulandu wa maka. Lesa ape Mwali naba Shibanga lintu isuma.', 'Wedding', array['wedding', 'ubwinga', 'marriage', 'mwali', 'shibanga', 'baume bwanakashi'], 'events', 5),

-- Education
('learn_bemba', 'Ukusambillia iciBemba ni cintu cisuma! Kuti twamba na English nangu iciBemba. Pishanya ici: "Uli shani?" = "How are you?"', 'I want to learn Bemba', array['learn', 'sambillia', 'study', 'learn bemba', 'bemba lessons', 'teach me', 'fundisha'], 'education', 7),
('learn_phrase', 'Pali ici: "Ee" = Yes, "Iye" = No, "Natotela" = Thank you, "Mwabonwa" = Hello. Bushe mulefwaya ukwishiba fimbi?', 'How do you say X in Bemba?', array['how do you say', 'translate', 'mulelanda', 'muciBemba', 'in bemba', 'kuti mwalanda', 'mulefwaya ukwishiba'], 'education', 7),

-- Introductions
('introduction_name', 'Ishina lyandi ni BembaBot! Ndi mwafwa wenu omukwai. Nalefwaya ukumwafwa. Bushe ishina lyenu?', 'What is your name?', array['your name', 'what name', 'ishina lyandi', 'niwe', 'ndiwe', 'bo uwe', 'name yandi', 'mwe'], 'introductions', 7),
('introduction_me', 'Mwabonwa [name]! Ni nsansa ukumona. Napauleni ndekwafwa. Bushe mulefwaya ifi?', 'My name is X', array['my name is', 'ishina lyandi ni', 'ndi', 'nine', 'nine [name]'], 'introductions', 6),

-- Small Talk
('smalltalk_home', 'Pa maka pa kayo. Lesa ape nshita isuma pa kayo. Bushe mulekala kwi?', 'Home', array['home', 'kayo', 'pamaka', 'house', 'anda', 'inyanda', 'mushi'], 'smalltalk', 5),
('smalltalk_work', 'Incito. Lesa akwafye ku ncito. Bushe mulecita ncito shani?', 'Work', array['work', 'incito', 'job', 'business', 'business', 'mulimo'], 'smalltalk', 5),
('smalltalk_school', 'Isukulu. Ukusambillila ni cintu cisuma. Bushe mulefwaya ukwishiba ifingi?', 'School', array['school', 'isukulu', 'sukulu', 'class', 'kalasi', 'teacher', 'mufundisha'], 'smalltalk', 5),

-- General
('general_help', 'Ndingamwafwa pa: (1) Imisango ya shiwi lya Lesa (Bible verses) (2) Imisango ya mapepo (prayer) (3) Ukwishiba ifya church (4) Amashiwi ya mu ciBemba (Bemba phrases) (5) Imicicitile (events). Bushe mulefwaya pali cimo?', 'What can you do?', array['what can you do', 'help me', 'help', 'kuti mwacita', 'finshi fingacitika', 'function', 'abilities', 'capabilities', 'services'], 'general', 7),
('general_age', 'Ndi lubali lwa teknoloji, nshili na myaka! Nalumbwa ukumwafwa fye.', 'How old are you?', array['how old', 'myaka', 'age', 'ukumenya', 'nkalamba'], 'general', 4),
('general_creator', 'Nalumbwa na [Your Name] mwaice uwaletemwa ukuproducesha ifyakubomba. Bushe mulefwaya ukumwafwa?', 'Who created you?', array['who created', 'who made', 'nalumbwa', 'creator', 'maker', 'developer', 'programmer', 'umulumbi'], 'general', 5),

-- Placeholder: Religion
('religion_jesus', 'Yesu Kristu ni Mwina Lesa. Alishile pa calo ukutula ifwe abantu. "Ine ndi mushila no bushe, no bumi: Takuli uwingafika kuli Tata, kekala kupita kuli ine." Yohane 14:6.', 'Tell me about Jesus', array['jesus', 'yesu', 'kristu', 'christ', 'messiah', 'mwina lesa'], 'religion', 8),
('religion_salvation', 'Ulubali lwa mu Baibolo lwati: Pakuti Lesa atemwe icilambo icakuti apeele Umwana wakwe uwabutankene, muntu onse uwamutemeno aleketala, lelo akwete ubumi ubwa muyayaya. Yohane 3:16. Bushe mulefwaya ukumfwila ifingi pali ici?', 'How to be saved?', array['saved', 'salvation', 'pulumusho', 'kupulukushiwa', 'born again', 'bukristu'], 'religion', 8),

-- Weather
('weather', 'Ino nshita, icilere cilecitika. Bushe mulefwaya ukwishiba ifya cilere ca lelo? Naletasha ukumona ifyo ifyo mulekala.', 'How is the weather?', array['weather', 'cilere', 'imfula', 'rain', 'sun', 'kasuba', 'ifwe', 'temperature', 'mfula'], 'weather', 5),

-- Shopping
('shopping_buy', 'Bushe mulefwaya ukushita? Kuti mwafwaya ukwishiba ifyo mwingashita? Napapata mwipusheni.', 'I want to buy', array['buy', 'shita', 'shopping', 'market', 'katuba', 'maakat', 'shop', 'musika'], 'shopping', 5),
('shopping_price', 'Ubucili? Bushe mulefwaya ukwishiba ubucili bwa cintu? Napapata mwampa ishina lya cintu.', 'How much is it?', array['price', 'cost', 'ubucili', 'cingasonta', 'how much', 'busulu', 'mulilo'], 'shopping', 5) on conflict (intent) do nothing;
