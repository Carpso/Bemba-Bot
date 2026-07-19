insert into dictionary_entries (english, bemba, phonetic, part_of_speech, category, example_english, example_bemba, grammatical_notes, related_terms) values

-- Greetings
('hello', 'Mwabonwa', '/mwɑːˈbɔːnwɑː/', 'interjection', 'greetings', 'Hello, how are you?', 'Mwabonwa, muli shani?', 'Formal greeting used for elders/respect', array['mwapoleni', 'mwabombeni', 'mulishani']),
('good morning', 'Mwabuka buti', '/mwɑːˈbuːkɑː ˈbuːti/', 'phrase', 'greetings', 'Good morning, how did you sleep?', 'Mwabuka buti? Busuku bwabuka?', 'Used before midday', array['mwabuka', 'bushiku']),
('good evening', 'Mwabomfwa ici', '/mwɑːˈbɔːmfwɑː ˈiːtʃi/', 'phrase', 'greetings', 'Good evening to you', 'Mwabomfwa ici? Cungulopo mwapola.', 'Used after sunset', array['mwabomfwa', 'cungulopo', 'icungulopo']),
('how are you', 'Muli shani', '/ˈmuːli ˈʃɑːni/', 'phrase', 'greetings', 'How are you doing?', 'Muli shani mukwai?', 'Can be shortened to "Mulishani"', array['mulishani', 'uli shani', 'nshani']),
('fine', 'Kabotu', '/kɑːˈbɔːtu/', 'adverb', 'greetings', 'I am fine, thank you', 'Ndi kabotu, natotela.', 'Response to "Muli shani"', array['bwino', 'ncoli']),
('thank you', 'Natotela', '/nɑːtɔːˈtɛːlɑː/', 'verb', 'gratitude', 'Thank you very much', 'Natotela sana!', 'From "ukutotela" (to thank)', array['natotela sana', 'twalumba', 'nalumba']),
('you are welcome', 'Mwapoleni', '/mwɑːpɔːˈlɛːni/', 'phrase', 'gratitude', 'You are welcome, my friend', 'Mwapoleni mukwai!', 'Also used as general polite term', array['natanshi']),
('goodbye', 'Shalapo', '/ʃɑːˈlɑːpɔː/', 'interjection', 'farewells', 'Goodbye, see you later', 'Shalapo mukwai! Twamona nimbi.', 'Said by the person leaving', array['shalenipo', 'nimusange']),
('see you later', 'Twamona nimbi', '/twɑːˈmɔːnɑː ˈniːmbi/', 'phrase', 'farewells', 'See you later, take care', 'Twamona nimbi, Lesa ape nawe.', 'Informal', array['twamona']),
('good night', 'Ulale bwino', '/uːˈlɑːlɛː ˈbwiːnɔː/', 'phrase', 'farewells', 'Good night, sleep well', 'Ulale bwino. Lesa akupe pa butulo.', 'Said before sleeping', array['ulale', 'butulo']),

-- Basic phrases
('yes', 'Ee', '/ɛːˈɛː/', 'interjection', 'phrases', 'Yes, that is correct', 'Ee, cine cine.', 'Also "Eeyo" for emphasis', array['eeyo', 'cine']),
('no', 'Iye', '/iːˈjɛː/', 'interjection', 'phrases', 'No, that is not true', 'Iye, te ifyo.', 'Also "Ne" in some dialects', array['ne', 'tapali']),
('please', 'Mwapoleni mukwai', '/mwɑːpɔːˈlɛːni ˈmuːkwɑːi/', 'adverb', 'phrases', 'Please help me', 'Mwapoleni mukwai, kuti mwangafwaya ukuntwafwa?', 'Polite request form', array['natotela', 'ndakwata umwenda']),
('sorry', 'Njelelwa', '/ndʒɛːˈlɛːlwɑː/', 'adjective', 'phrases', 'I am very sorry', 'Njelelwa mukwai. Lyonse pali ifi.', 'Also "Njeleniko"', array['njeleniko', 'lekelela']),
('what', 'Finshi', '/ˈfiːnʃi/', 'pronoun', 'phrases', 'What is this?', 'Finshi ici?', 'Interrogative', array['chinshi']),
('why', 'Pafinshi', '/pɑːˈfiːnʃi/', 'adverb', 'phrases', 'Why are you crying?', 'Pafinshi ulelila?', 'Interrogative', array['camulandu']),
('when', 'Lwishi', '/ˈlwiːʃi/', 'adverb', 'phrases', 'When will you come?', 'Lwishi mukesa?', 'Interrogative', array['nshita shani']),
('who', 'Banani', '/bɑːˈnɑːni/', 'pronoun', 'phrases', 'Who is that?', 'Banani ulya?', 'Interrogative', array['nani']),
('where', 'Kwi', '/kwiː/', 'adverb', 'phrases', 'Where are you going?', 'Uleeya kwi?', 'Interrogative', array['uku', 'palikwi', 'kumwi']),
('how', 'Shani', '/ˈʃɑːni/', 'adverb', 'phrases', 'How do you do it?', 'Mulecita shani?', 'Interrogative', array['moli', 'muli shani']),

-- Family
('mother', 'Mayo', '/ˈmɑːjɔː/', 'noun', 'family', 'My mother is at home', 'Bana mayo bali pa maka.', 'Honorific: "Bana mayo"', array['bana mayo', 'mama', 'mama yandi']),
('father', 'Shi', '/ʃiː/', 'noun', 'family', 'My father is a teacher', 'Bana shi ni mufundisha.', 'Honorific: "Bana shi"', array['bana shi', 'tata', 'awishi']),
('child', 'Mwana', '/ˈmwɑːnɑː/', 'noun', 'family', 'The child is playing', 'Umwana aleyangalila.', 'Plural: "Abana" (children)', array['umwana', 'abana', 'ice']),
('children', 'Abana', '/ɑːˈbɑːnɑː/', 'noun', 'family', 'The children are learning', 'Abana balesambillia.', 'Plural of "Umwana"', array['mwana', 'umwana']),
('husband', 'Shibanga', '/ʃiːˈbɑːŋɡɑː/', 'noun', 'family', 'Her husband is kind', 'Shibanga muntu uwabuti.', 'Also "Umwaume"', array['umwaume', 'mwaume']),
('wife', 'Bakashana', '/bɑːkɑːˈʃɑːnɑː/', 'noun', 'family', 'His wife is cooking', 'Bakashana balepika.', 'Also "Umwanakashi"', array['umwanakashi', 'mwanakashi']),
('grandmother', 'Nshikulu', '/nʃiːˈkuːluː/', 'noun', 'family', 'Grandmother tells stories', 'Nshikulu alelanda ifyabukulu.', 'Can also mean "grandchild"', array['mayo ukulu', 'bankulu']),
('grandfather', 'Shikulu', '/ʃiːˈkuːluː/', 'noun', 'family', 'My grandfather is old', 'Shikulu muntu uwakalamba.', 'Respect term for elder', array['shi ukulu']),
('brother', 'Ndume', '/ˈnduːmɛː/', 'noun', 'family', 'My brother lives in Lusaka', 'Ndume yandi akala mu Lusaka.', 'Also "Mukwai" for older brother', array['mukwai', 'munyina']),
('sister', 'Nkashi', '/ˈnkɑːʃi/', 'noun', 'family', 'My sister is a nurse', 'Nkashi yandi ni nesi.', 'Also "Mukwai" for older sister', array['mukwai', 'munyina']),
('baby', 'Kace', '/ˈkɑːtʃɛː/', 'noun', 'family', 'The baby is sleeping', 'Umwana kace alepantina.', 'Diminutive form', array['umwana', 'mwana']),

-- Time & Numbers
('one', 'Cimo', '/ˈtʃiːmɔː/', 'numeral', 'numbers', 'I have one book', 'Ndi na cimo ibuuku.', 'Counting form', array['pamo', '1']),
('two', 'Tubili', '/tuːˈbiːli/', 'numeral', 'numbers', 'Two children are here', 'Abana tubili bali pano.', 'Counting form', array['fibili', '2']),
('three', 'Tutatu', '/tuːˈtɑːtu/', 'numeral', 'numbers', 'Three days remaining', 'Inshita tutatu yasala.', 'Counting form', array['fitatu', '3']),
('four', 'Fine', '/ˈfiːnɛː/', 'numeral', 'numbers', 'Four houses', 'Amanda fine.', 'Counting form', array['ne', '4']),
('five', 'Fisano', '/fiːˈsɑːnɔː/', 'numeral', 'numbers', 'Five fingers', 'Iminwe fisano.', 'Counting form', array['sano', '5']),
('six', 'Mutanda', '/muːˈtɑːndɑː/', 'numeral', 'numbers', 'Six people came', 'Abantu mutanda baishile.', 'Counting form', array['6']),
('seven', 'Cine lubali', '/ˈtʃiːnɛː luːˈbɑːli/', 'numeral', 'numbers', 'Seven days in a week', 'Lubali cine mulungu.', 'Literally "four plus three"', array['7']),
('eight', 'Cine konse konse', '/ˈtʃiːnɛː ˈkɔːnsɛː ˈkɔːnsɛː/', 'numeral', 'numbers', 'Eight students', 'Ba sucile cine konse konse.', 'Literally "four twice"', array['8']),
('nine', 'Pabula', '/pɑːˈbuːlɑː/', 'numeral', 'numbers', 'Nine months', 'Myeshi pabula.', 'Counting form', array['9']),
('ten', 'Ikumi', '/iːˈkuːmi/', 'numeral', 'numbers', 'Ten Zambian kwacha', 'Ikumi ya kwacha.', 'Counting form', array['10']),
('hundred', 'Mwanda', '/ˈmwɑːndɑː/', 'numeral', 'numbers', 'One hundred people', 'Abantu mwanda.', 'Counting form', array['100']),
('today', 'Lelo', '/ˈlɛːlɔː/', 'adverb', 'time', 'Today is Sunday', 'Lelo ni pa Sunday.', 'Time reference', array['lelo']),
('yesterday', 'Mailo', '/mɑːˈiːlɔː/', 'adverb', 'time', 'Yesterday I went to church', 'Mailo naliile ku church.', 'Time reference', array['mailo']),
('tomorrow', 'Lucelo', '/luːˈtʃɛːlɔː/', 'adverb', 'time', 'Tomorrow we will meet', 'Lucelo twamona.', 'Time reference', array['lucelo']),
('morning', 'Ubushiku', '/uːˈbuːʃiːku/', 'noun', 'time', 'Early morning', 'Ubushiku bwacili.', 'Time of day', array['bushiku']),
('evening', 'Icungulopo', '/iːtʃuːŋɡuːˈlɔːpɔː/', 'noun', 'time', 'Good evening', 'Icungulopo mwapola.', 'Time of day', array['cungulopo']),
('night', 'Ubushiku', '/uːˈbuːʃiːku/', 'noun', 'time', 'Good night', 'Ulale bwino ubushiku.', 'Also means "morning"', array['bushiku', 'butulo']),
('day', 'Ubushiku', '/uːˈbuːʃiːku/', 'noun', 'time', 'Have a good day', 'Mwapata ubushiku isuma.', 'Context-dependent', array['bushiku']),

-- Food
('nshima', 'Inshima', '/iːnˈʃiːmɑː/', 'noun', 'food', 'I eat nshima every day', 'Ndelya inshima bushiku bonse.', 'Staple food made from maize meal', array['ubwali', 'nshim', 'mealie meal']),
('chicken', 'Inkoko', '/iːnˈkɔːkɔː/', 'noun', 'food', 'I like chicken', 'Nditemwa inkoko.', 'Also called "kuku"', array['kuku', 'ififi']),
('fish', 'Isabi', '/iːˈsɑːbi/', 'noun', 'food', 'Fish is healthy', 'Isabi ni bwamoyo.', 'Kapenta is a small dried fish', array['ifisabi', 'kapenta', 'mpale']),
('vegetables', 'Umutuntu', '/uːmuːˈtuːntuː/', 'noun', 'food', 'I am cooking vegetables', 'Ndlepika umutuntu.', 'Rape/collard greens', array['ndiwo', 'mituntu', 'bonde', 'kalembula']),
('water', 'A menshi', '/ɑː ˈmɛːnʃi/', 'noun', 'food', 'Give me water', 'Mpeele amenshi.', 'Always plural form', array['menshi', 'amenshi', 'amanzi']),
('sugar', 'Ishuga', '/iːˈʃuːɡɑː/', 'noun', 'food', 'Add sugar to tea', 'Ika ishuga mu tii.', 'Borrowed from English', array['shuga']),
('salt', 'Umunyu', '/uːˈmuːɲuː/', 'noun', 'food', 'The food needs salt', 'Ifyakulya fipanda umunyu.', 'Basic seasoning', array['munyu']),
('oil', 'Amafuta', '/ɑːmɑːˈfuːtɑː/', 'noun', 'food', 'Fry with oil', 'Ikaba na mafuta.', 'Also means "fat/grease"', array['mafuta']),

-- Body
('head', 'Umutwe', '/uːˈmuːtwɛː/', 'noun', 'body', 'My head hurts', 'Umutwe wandi uluuma.', 'Body part', array['mtwe']),
('eye', 'Ilinso', '/iːˈliːnsɔː/', 'noun', 'body', 'Her eyes are beautiful', 'A menso yakwe yasuma.', 'Plural: "A menso"', array['menso', 'linso']),
('ear', 'Ukutwi', '/uːˈkuːtwi/', 'noun', 'body', 'Listen with your ears', 'Uteka ukutwi.', 'Plural: "A matwi"', array['matwi', 'twi']),
('mouth', 'Ukanwa', '/uːˈkɑːnwɑː/', 'noun', 'body', 'Open your mouth', 'Isula ukanwa.', 'Body part', array['kanwa']),
('hand', 'Ukuboko', '/uːkuːˈbɔːkɔː/', 'noun', 'body', 'Raise your hand', 'Anyula ukuboko.', 'Plural: "A maboko"', array['maboko', 'boko']),
('leg', 'Ukukulu', '/uːˈkuːkuːluː/', 'noun', 'body', 'My leg is tired', 'Ukukulu wandi nakowa.', 'Plural: "A makulu"', array['makulu', 'kulu']),
('heart', 'Umutima', '/uːmuːˈtiːmɑː/', 'noun', 'body', 'Love with all your heart', 'Temwa na mutima wonse.', 'Also means "soul/emotions"', array['mtima']),
('blood', 'Ulopa', '/uːˈlɔːpɑː/', 'noun', 'body', 'Jesus shed His blood', 'Yesu akete ulopa.', 'Body fluid', array['lopa']),

-- Religion
('God', 'Lesa', '/ˈlɛːsɑː/', 'noun', 'faith', 'God loves you', 'Lesa akutemwa.', 'Supreme being', array['atali', 'yave', 'jehovah']),
('Jesus', 'Yesu', '/ˈjɛːsuː/', 'noun', 'faith', 'Jesus saves', 'Yesu alepulusha.', 'Son of God', array['yesu kristu', 'kristu', 'messiah']),
('Christ', 'Kristu', '/ˈkriːstuː/', 'noun', 'faith', 'Christ died for us', 'Kristu afwile ifwe.', 'Messiah', array['yesu kristu']),
('bible', 'Baibolo', '/bɑːiːˈbɔːlɔː/', 'noun', 'faith', 'Read the Bible daily', 'Beleni Baibolo bushiku bonse.', 'Scripture', array['baibolo', 'lubali']),
('prayer', 'Ulapilo', '/uːlɑːˈpiːlɔː/', 'noun', 'faith', 'Let us pray', 'Natulapile.', 'Communication with God', array['kulapila', 'mapepo']),
('church', 'Mushitishi', '/muːʃiːˈtiːʃi/', 'noun', 'faith', 'I go to church on Sunday', 'Ndeeya ku mushitishi pa Sunday.', 'Also "Church" is commonly used', array['church', 'mushitishi']),
('praise', 'Ukutasha', '/uːkuːˈtɑːʃɑː/', 'verb', 'faith', 'Praise the Lord', 'Tasha Lesa!', 'Worship expression', array['tasha', 'kutasha']),
('love', 'Utemwa', '/uːˈtɛːmwɑː/', 'noun', 'faith', 'God is love', 'Lesa ni temwa.', 'Also "ukutemwa" as verb', array['temwa', 'kutemwa']),
('faith', 'Icilo', '/iːˈtʃiːlɔː/', 'noun', 'faith', 'Keep your faith', 'Citila icilo.', 'Belief/trust', array['icilo', 'cetekela']),
('sin', 'Ububi', '/uːˈbuːbi/', 'noun', 'faith', 'Forgive our sins', 'Lekelela ifibi fyetu.', 'Wrongdoing', array['ifibi', 'bubi']),
('salvation', 'Ubupulushi', '/uːbuːpuːˈluːʃi/', 'noun', 'faith', 'Salvation is in Christ', 'Ubupulushi buli mu Kristu.', 'Being saved', array['pulumusho', 'kupulukushiwa']),

-- Nature
('sun', 'Akasuba', '/ɑːkɑːˈsuːbɑː/', 'noun', 'nature', 'The sun is hot', 'Akasuba kalapya.', 'Also "kasuba"', array['kasuba']),
('moon', 'Ukwezi', '/uːˈkwɛːzi/', 'noun', 'nature', 'The moon is bright', 'Ukwezi kulemunina.', 'Lunar body', array['kwezi', 'mweshi']),
('star', 'Inyenyezi', '/iːɲɛːˈɲɛːzi/', 'noun', 'nature', 'Stars shine at night', 'Inyenyezi shilemunina ubushiku.', 'Celestial body', array['nyenyezi']),
('rain', 'Imfula', '/iːmˈfuːlɑː/', 'noun', 'nature', 'It is raining', 'Imfula ilekwa.', 'Precipitation', array['mfula', 'fula']),
('wind', 'Umweo', '/uːˈmwɛːɔː/', 'noun', 'nature', 'The wind is blowing', 'Umweo uleputa.', 'Also means "spirit/breath"', array['mweo']),
('fire', 'Umulilo', '/uːmuːˈliːlɔː/', 'noun', 'nature', 'Fire is hot', 'Umulilo ulapya.', 'Element', array['mulilo']),
('water', 'A menshi', '/ɑː ˈmɛːnʃi/', 'noun', 'nature', 'Water is life', 'A menshi ni bwamoyo.', 'Also "amenshi"', array['amenshi', 'menshi']),
('tree', 'Umutondo', '/uːmuːˈtɔːndɔː/', 'noun', 'nature', 'A tall tree', 'Umutondo utali.', 'Also general "icimuti"', array['icimuti', 'miti']),
('flower', 'Iluwa', '/iːˈluːwɑː/', 'noun', 'nature', 'A beautiful flower', 'Iluwa isuma.', 'Plant', array['maluba']),
('mountain', 'Ulucele', '/uːluːˈtʃɛːlɛː/', 'noun', 'nature', 'The mountain is high', 'Ulucele ulatalika.', 'Geographic feature', array['lucele', 'impili']),

-- Directions
('church', 'Mushitishi', '/muːʃiːˈtiːʃi/', 'noun', 'directions', 'Where is the church?', 'Pali kwi mushitishi?', 'Also "Church"', array['church']),
('hospital', 'Ipitala', '/iːpiːˈtɑːlɑː/', 'noun', 'directions', 'Take me to the hospital', 'Ntwale ku cipatala.', 'Also "Cipatala"', array['cipatala', 'musebo']),
('school', 'Isukulu', '/iːˈsuːkuːluː/', 'noun', 'directions', 'The school is far', 'Isukulu lilikutali.', 'Educational institution', array['sukulu']),
('market', 'Musika', '/muːˈsiːkɑː/', 'noun', 'directions', 'I am going to the market', 'Ndeeya ku musika.', 'Marketplace', array['katuba', 'maakat']),
('road', 'Inshila', '/iːnˈʃiːlɑː/', 'noun', 'directions', 'This road leads to town', 'Inshila iyi yakuya ku tauni.', 'Path/street', array['nshila', 'musebo']),
('house', 'Inyanda', '/iːˈɲɑːndɑː/', 'noun', 'directions', 'My house is white', 'Inyanda yandi ni ubuta.', 'Home/building', array['anda', 'nyanda']),
('home', 'Pa maka', '/pɑː ˈmɑːkɑː/', 'noun', 'directions', 'I am going home', 'Ndeeya pa maka.', 'One''s residence', array['kayo', 'pamaka']),

-- Verbs
('to eat', 'Ukulya', '/uːˈkuːʎɑː/', 'verb', 'verbs', 'I want to eat nshima', 'Ndefwaya ukulya inshima.', 'Regular verb', array['kulya', 'lya']),
('to drink', 'Ukunwa', '/uːˈkuːnwɑː/', 'verb', 'verbs', 'Drink water', 'Nwa amenshi.', 'Regular verb', array['kunwa', 'nwa']),
('to go', 'Ukuya', '/uːˈkuːjɑː/', 'verb', 'verbs', 'I am going to church', 'Ndeeya ku mushitishi.', 'Irregular: "ya/eya"', array['kuya', 'ya', 'eya']),
('to come', 'Ukukwata', '/uːkuːˈkwɑːtɑː/', 'verb', 'verbs', 'Come here', 'Isa pano.', 'Also "Ukusa/Ukwisa"', array['kusa', 'isa', 'kwisa']),
('to see', 'Ukumona', '/uːkuːˈmɔːnɑː/', 'verb', 'verbs', 'I see you', 'Ndimona we.', 'Regular verb', array['kwisha', 'mona']),
('to hear', 'Ukumfwa', '/uːˈkuːmfwɑː/', 'verb', 'verbs', 'I hear you clearly', 'Ndimfwa bwino.', 'Also "to feel"', array['kumfwa', 'mfwa']),
('to speak', 'Ukulanda', '/uːkuːˈlɑːndɑː/', 'verb', 'verbs', 'Speak Bemba', 'Landa iciBemba.', 'Also "to talk/say"', array['kuylanda', 'landa']),
('to love', 'Ukutemwa', '/uːkuːˈtɛːmwɑː/', 'verb', 'verbs', 'I love you', 'Nikutemwa.', 'Also "to like"', array['kutemwa', 'temwa']),
('to pray', 'Ukulapila', '/uːkuːlɑːˈpiːlɑː/', 'verb', 'verbs', 'Let us pray together', 'Tulapile pamo.', 'Religious verb', array['kulapila', 'lapila']),
('to buy', 'Ukushita', '/uːkuːˈʃiːtɑː/', 'verb', 'verbs', 'I want to buy food', 'Ndefwaya ukushita ifyakulya.', 'Commerce verb', array['kushita', 'shita']),
('to work', 'Ukubomba', '/uːkuːˈbɔːmbɑː/', 'verb', 'verbs', 'I am working today', 'Ndebomba lelo.', 'Also "to do"', array['kubomba', 'bomba', 'incito']),
('to learn', 'Ukusambillia', '/uːkuːsɑːmbiːˈʎiːɑː/', 'verb', 'verbs', 'I am learning Bemba', 'Ndesambillia iciBemba.', 'Study/learn', array['kusambillia', 'sambillia', 'sambilila']),
('to help', 'Ukwafwa', '/uːˈkwɑːfwɑː/', 'verb', 'verbs', 'Help me please', 'Ntwafweni mwapoleni.', 'Assistance verb', array['kwafwa', 'mwafwa', 'kafwa']),
('to walk', 'Ukutambala', '/uːkuːtɑːmˈbɑːlɑː/', 'verb', 'verbs', 'Walk slowly', 'Tambala maka maka.', 'Movement verb', array['kutambala', 'tambala', 'enda']),

-- Adjectives
('good', 'Isuma', '/iːˈsuːmɑː/', 'adjective', 'adjectives', 'This food is good', 'Ifi fyakulya ni suma.', 'Describes quality', array['suma', 'bwino', 'kabotu']),
('bad', 'Ibi', '/iːˈbi/', 'adjective', 'adjectives', 'That is bad', 'Ifyo ni fibi.', 'Describes quality', array['fibi', 'bubi']),
('big', 'Ikalamba', '/iːkɑːˈlɑːmbɑː/', 'adjective', 'adjectives', 'A big house', 'Inyanda ikalamba.', 'Describes size', array['kalamba', 'nkumba']),
('small', 'Ice', '/iːˈtʃɛː/', 'adjective', 'adjectives', 'A small child', 'Umwana wace.', 'Describes size', array['kace', 'kace kace']),
('hot', 'Ikapya', '/iːkɑːˈpjɑː/', 'adjective', 'adjectives', 'Hot water', 'A menshi apya.', 'Describes temperature', array['kapya', 'pya']),
('cold', 'Ikatontola', '/iːkɑːtɔːnˈtɔːlɑː/', 'adjective', 'adjectives', 'Cold water', 'A menshi atontola.', 'Describes temperature', array['kutontola', 'tontola']),
('new', 'Ipya', '/iːˈpjɑː/', 'adjective', 'adjectives', 'A new car', 'I motoka ipya.', 'Describes age', array['pya']),
('old', 'Ikalamba', '/iːkɑːˈlɑːmbɑː/', 'adjective', 'adjectives', 'An old person', 'Muntu uwakalamba.', 'Also means "big/important"', array['kalamba', 'nkalamo']),
('beautiful', 'Iyemba', '/iːˈjɛːmbɑː/', 'adjective', 'adjectives', 'A beautiful woman', 'Umwanakashi uwayemba.', 'Describes appearance', array['yemba', 'suma']),

-- People
('person', 'Muntu', '/ˈmuːntuː/', 'noun', 'people', 'One person came', 'Muntu umo aishile.', 'Plural: "Abantu"', array['abantu', 'bantu']),
('people', 'Abantu', '/ɑːˈbɑːntuː/', 'noun', 'people', 'Many people are here', 'Abantu abengi bali pano.', 'Plural of "Muntu"', array['muntu', 'bantu']),
('man', 'Umwaume', '/uːˈmwɑːuːmɛː/', 'noun', 'people', 'A strong man', 'Umwaume uwakosa.', 'Male adult', array['mwaume', 'baume']),
('woman', 'Umwanakashi', '/uːmwɑːnɑːˈkɑːʃi/', 'noun', 'people', 'A kind woman', 'Umwanakashi uwabuti.', 'Female adult', array['mwanakashi', 'bakashana']),
('friend', 'Munandi', '/muːˈnɑːndi/', 'noun', 'people', 'My friend is here', 'Munandi ali pano.', 'Companion', array['munandi', 'kafundwa']),
('teacher', 'Umufundisha', '/uːmuːfuːnˈdiːʃɑː/', 'noun', 'people', 'The teacher is teaching', 'Umufundisha alefundisha.', 'Educator', array['mufundisha', 'fundisha']),
('chief', 'Umwina', '/uːˈmwiːnɑː/', 'noun', 'people', 'The chief has spoken', 'Umwina alandile.', 'Traditional ruler', array['mwina', 'fiti']),

-- Weather
('weather', 'Icilere', '/iːtʃiːˈlɛːrɛː/', 'noun', 'weather', 'The weather is fine today', 'Icilere cilasuma lelo.', 'Climate/conditions', array['cilere']),
('rain', 'Imfula', '/iːmˈfuːlɑː/', 'noun', 'weather', 'It will rain today', 'Imfula ilekwa lelo.', 'Precipitation', array['mfula']),
('sunny', 'Akasuba kapya', '/ɑːkɑːˈsuːbɑː ˈkɑːpjɑː/', 'adjective', 'weather', 'It is sunny today', 'Akasuba kapya lelo.', 'Hot sun', array['kasuba']),
('cloud', 'Ikumbi', '/iːˈkuːmbi/', 'noun', 'weather', 'Clouds are gathering', 'A makumbi yalelongana.', 'Also "A makumbi"', array['makumbi']),
('windy', 'Umweo ulaputa', '/uːˈmwɛːɔː uːlɑːˈpuːtɑː/', 'phrase', 'weather', 'It is windy today', 'Umweo ulaputa lelo.', 'Wind condition', array['mweo']),

-- Education
('book', 'Ibuuku', '/iːˈbuːkuː/', 'noun', 'education', 'Read the book', 'Belengani ibuuku.', 'Also "Icitabu"', array['icitabu', 'ibuuku']),
('pen', 'Ikalamo', '/iːkɑːˈlɑːmɔː/', 'noun', 'education', 'Write with a pen', 'Lemba na kalamo.', 'Writing tool', array['kalamo', 'pen']),
('word', 'Ishiwi', '/iːˈʃiːwi/', 'noun', 'education', 'Learn new words', 'Sambillia amashiwi apya.', 'Vocabulary unit', array['amashiwi', 'ishiwi']),
('name', 'Ishina', '/iːˈʃiːnɑː/', 'noun', 'education', 'What is your name?', 'Ishina lyenu nwe?', 'Identifier', array['ishina']),

-- Shopping
('money', 'Indalama', '/iːndɑːˈlɑːmɑː/', 'noun', 'shopping', 'Do you have money?', 'Bushe mwina indalama?', 'Currency', array['ndalama', 'infela']),
('price', 'Ubucili', '/uːbuːˈtʃiːli/', 'noun', 'shopping', 'What is the price?', 'Ubucili bwinga?', 'Cost', array['bucili', 'musolo']),
('buy', 'Ukushita', '/uːkuːˈʃiːtɑː/', 'verb', 'shopping', 'I want to buy', 'Ndefwaya ukushita.', 'Purchase verb', array['kushita', 'shita']),
('sell', 'Ukushitisha', '/uːkuːʃiːˈtiːʃɑː/', 'verb', 'shopping', 'They sell vegetables', 'Balepita umutuntu.', 'Commerce verb', array['kushitisha', 'pitisha', 'pita']),

-- Introductions
('my name is', 'Ishina lyandi ni', '/iːˈʃiːnɑː ˈʎɑːndi nɪ/', 'phrase', 'introductions', 'My name is John', 'Ishina lyandi ni John.', 'Self-introduction', array['nine', 'ndi']),
('I am', 'Ndi', '/ndi/', 'verb', 'introductions', 'I am a teacher', 'Ndi mufundisha.', 'First person copula', array['nine']),
('you are', 'Uli', '/uːˈli/', 'verb', 'introductions', 'You are kind', 'Uli muntu uwabuti.', 'Second person copula', array['muli', 'uli']),

-- Emergency
('help', 'Mwafwa', '/ˈmwɑːfwɑː/', 'noun', 'emergency', 'I need help!', 'Ndefwaya umwafwa!', 'Emergency request', array['umwafwa', 'mwafwa']),
('emergency', 'Ibutankene', '/iːbuːtɑːnˈkɛːnɛː/', 'noun', 'emergency', 'This is an emergency', 'Ici ni butankene.', 'Urgent situation', array['butankene']),
('police', 'Police', '/pɔːˈliːsɛː/', 'noun', 'emergency', 'Call the police!', 'Ita police!', 'Emergency number: 991', array['mapolice']),
('ambulance', 'Ambulance', '/ɑːmbuːˈlɑːnsɛː/', 'noun', 'emergency', 'Call an ambulance', 'Ita ambulance pa 992.', 'Emergency vehicle', array['ambulansi']),
('doctor', 'Dokota', '/dɔːˈkɔːtɑː/', 'noun', 'emergency', 'Take me to the doctor', 'Ntwale ku dokota.', 'Medical professional', array['dokota', 'musebo']),
('pain', 'Ulubono', '/uːluːˈbɔːnɔː/', 'noun', 'emergency', 'I am in pain', 'Ndi lubono.', 'Physical pain', array['lubono', 'bulwendo']),

-- Events
('wedding', 'Ubwinga', '/uːˈbwiːnɡɑː/', 'noun', 'events', 'The wedding is next week', 'Ubwinga buli mulungu uwakunkulwako.', 'Marriage ceremony', array['bwinga', 'mwali']),
('meeting', 'Imono', '/iːˈmɔːnɔː/', 'noun', 'events', 'Church meeting on Wednesday', 'Imono ya mushitishi pa Wednesday.', 'Gathering', array['mono', 'mulandu']),

-- General
('yes', 'Ee', '/ɛːˈɛː/', 'interjection', 'general', 'Yes, I understand', 'Ee, ndimfwa.', 'Affirmative', array['eeyo', 'cine']),
('no', 'Iye', '/iːˈjɛː/', 'interjection', 'general', 'No, thank you', 'Iye natotela.', 'Negative', array['ne']),
('okay', 'Kabotu', '/kɑːˈbɔːtu/', 'interjection', 'general', 'Okay, I will come', 'Kabotu, ndikwisa.', 'Agreement', array['bwino', 'kalibu']),
('well done', 'Mwapola', '/mwɑːˈpɔːlɑː/', 'phrase', 'general', 'Well done on your work!', 'Mwapola pa mulimo wenu!', 'Praise', array['mapola', 'wapola'])
on conflict (id) do nothing;
