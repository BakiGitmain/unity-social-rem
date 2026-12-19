-- Lesson 4.1 Speaking: Vowel Sounds, So and Neither, Apologizing
-- english / grade 9 / Unit Four
-- Generated from content/lessons/english/grade-9/unit-4/4-1.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

do $migration$
declare
  v_grade_id  uuid;
  v_unit_id   uuid;
  v_lesson_id uuid;
  v_quiz_id   uuid;
begin
  select g.id into v_grade_id
    from public.grades g join public.subjects s on s.id = g.subject_id
   where s.slug = 'english' and g.number = 9;
  if v_grade_id is null then
    raise exception 'Grade 9 of subject english does not exist';
  end if;

  -- Create the unit if it does not exist yet.
  insert into public.units (grade_id, number, slug, label_en, label_am, title_en, title_am, description_en, description_am)
  values (v_grade_id, 4, 'unit-4', 'Unit Four', 'ምዕራፍ አራት', 'Artificial Intelligence', 'ሰው ሠራሽ አስተውሎት (Artificial Intelligence)', 'Pronunciation, so and neither, apologizing, a reading on new technologies and jobs, collocations, phrasal verbs and the past passive.', 'አነባበብ፣ so እና neither፣ ይቅርታ መጠየቅ፣ ስለ አዳዲስ ቴክኖሎጂዎችና ሥራ ንባብ፣ ተጓዳኝ ቃላት፣ ሐረጋዊ ግሶችና ያለፈ ጊዜ ተገብሮ።')
  on conflict (grade_id, number) do nothing;
  select id into v_unit_id from public.units where grade_id = v_grade_id and number = 4;

  -- Never duplicate a lesson.
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '4.1') then
    raise exception 'Lesson 4.1 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '4.1', '4-1', 1, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '4-1', sort_order = 1, section_code = '4.1',
    section_title_en = 'Speaking: Vowel Sounds, So and Neither, Apologizing', section_title_am = 'ንግግር፦ የአናባቢ ድምፆች፣ So እና Neither፣ ይቅርታ መጠየቅ',
    title_en = 'Speaking: Vowel Sounds, So and Neither, Apologizing', title_am = 'ንግግር፦ የአናባቢ ድምፆች፣ So እና Neither፣ ይቅርታ መጠየቅ',
    summary_en = 'Hear the difference between short and long vowels, agree with "So do I" and "Neither can I", and make and accept apologies politely.', summary_am = 'በአጭርና ረጅም አናባቢዎች መካከል ያለውን ልዩነት መለየት፣ በ"So do I" እና "Neither can I" መስማማት፣ እና በጨዋነት ይቅርታ መጠየቅና መቀበል።',
    minutes = 12, main_topics = '[{"title":{"en":"Vowels","am":"አናባቢዎች"},"points":[{"en":"Short vs long: ship /ɪ/ – sheep /iː/, full /ʊ/ – fool /uː/, cat /æ/ – cart /ɑː/, not /ɒ/ – law /ɔː/.","am":"አጭር እና ረጅም፦ ship /ɪ/ – sheep /iː/፣ full /ʊ/ – fool /uː/፣ cat /æ/ – cart /ɑː/፣ not /ɒ/ – law /ɔː/።"}]},{"title":{"en":"So and neither","am":"So እና neither"},"points":[{"en":"Positive statement → So + helping verb + subject (So do I, So can Jenny, So is Rafael).","am":"አዎንታዊ → So + አጋዥ ግስ + ባለቤት (So do I፣ So can Jenny፣ So is Rafael)።"},{"en":"Negative statement → Neither/Nor + POSITIVE helping verb + subject (Neither do I, never \"Neither don''t I\").","am":"አሉታዊ → Neither/Nor + አዎንታዊ አጋዥ ግስ + ባለቤት (Neither do I፤ \"Neither don''t I\" በፍጹም)።"},{"en":"Same helping verb as speaker A; no helping verb → do/does/did.","am":"እንደ ተናጋሪ ሀ ያው አጋዥ ግስ፤ ከሌለ → do/does/did።"},{"en":"hardly, seldom, rarely, never → negative → neither. Informal: Me too / Me neither.","am":"hardly፣ seldom፣ rarely፣ never → አሉታዊ → neither። መደበኛ ያልሆነ፦ Me too / Me neither።"}]},{"title":{"en":"Apologizing","am":"ይቅርታ መጠየቅ"},"points":[{"en":"Make: I''m sorry for..., I apologize for..., Please forgive me for..., It was my fault, I didn''t mean to...","am":"መጠየቅ፦ I''m sorry for...፣ I apologize for...፣ Please forgive me for...፣ It was my fault፣ I didn''t mean to..."},{"en":"Accept: That''s all right, Never mind, Don''t worry about it, No problem, Forget it, Apology accepted.","am":"መቀበል፦ That''s all right፣ Never mind፣ Don''t worry about it፣ No problem፣ Forget it፣ Apology accepted።"},{"en":"apologize TO someone FOR something.","am":"apologize TO ሰው FOR ነገር።"}]}]'::jsonb, glossary = '[{"term":{"en":"short vowels","am":"አጭር አናባቢዎች"},"definition":{"en":"Vowel sounds said quickly, e.g. /ɪ/ in ship.","am":"በፍጥነት የሚነገሩ አናባቢ ድምፆች፤ ለምሳሌ /ɪ/ በship።"}},{"term":{"en":"long vowels","am":"ረጅም አናባቢዎች"},"definition":{"en":"Vowel sounds held longer, marked ː, e.g. /iː/ in sheep.","am":"ረዘም ብለው የሚነገሩ አናባቢዎች፣ በː የሚጻፉ፤ ለምሳሌ /iː/ በsheep።"}},{"term":{"en":"so","am":"so (ደግሞ)"},"definition":{"en":"Used to agree with a positive statement: So + helping verb + subject (So do I).","am":"ከአዎንታዊ ዓረፍተ ነገር ጋር ለመስማማት፦ So + አጋዥ ግስ + ባለቤት (So do I)።"}},{"term":{"en":"neither","am":"neither (ደግሞ አይደለም)"},"definition":{"en":"Used to agree with a negative statement: Neither + positive helping verb + subject (Neither can I).","am":"ከአሉታዊ ዓረፍተ ነገር ጋር ለመስማማት፦ Neither + አዎንታዊ አጋዥ ግስ + ባለቤት (Neither can I)።"}},{"term":{"en":"apologizing","am":"ይቅርታ መጠየቅ"},"definition":{"en":"Saying sorry and taking responsibility for a mistake.","am":"ይቅርታ ማለትና ለስሕተት ኃላፊነት መውሰድ።"}}]'::jsonb,
    homework = '[{"id":"hw1","type":"choice","question":{"en":"Bejiga: My mobile telephone has lots of modern applications.\nHirut: ______","am":"Bejiga: My mobile telephone has lots of modern applications.\nHirut: ______ (ትክክለኛውን ምላሽ ምረጡ)"},"tip":{"en":"Positive statement → so; negative statement (not, never, seldom, hardly) → neither. Match the helping verb.","am":"አዎንታዊ → so፤ አሉታዊ (not፣ never፣ seldom፣ hardly) → neither። አጋዥ ግሱን አዛምዱ።"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":0,"options":[{"en":"so has mine","am":"so has mine"},{"en":"so is mine","am":"so is mine"},{"en":"neither has mine","am":"neither has mine"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Positive with \"has\" → so has mine.","am":"አዎንታዊ \"has\" → so has mine።"}}],"answer":{"en":"so has mine","am":"so has mine"}}},{"id":"hw2","type":"choice","question":{"en":"Bejiga: My mother hates mischievous people.\nHirut: ______","am":"Bejiga: My mother hates mischievous people.\nHirut: ______ (ትክክለኛውን ምላሽ ምረጡ)"},"tip":{"en":"Positive statement → so; negative statement (not, never, seldom, hardly) → neither. Match the helping verb.","am":"አዎንታዊ → so፤ አሉታዊ (not፣ never፣ seldom፣ hardly) → neither። አጋዥ ግሱን አዛምዱ።"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":0,"options":[{"en":"so does my father","am":"so does my father"},{"en":"so is my father","am":"so is my father"},{"en":"neither is my father","am":"neither is my father"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Positive, present simple (hates, no helping verb) → so does.","am":"አዎንታዊ፣ አጋዥ ግስ የለም (hates) → so does።"}}],"answer":{"en":"so does my father","am":"so does my father"}}},{"id":"hw3","type":"choice","question":{"en":"Bejiga: My friend and I seldom revise each day''s lesson every evening.\nHirut: ______","am":"Bejiga: My friend and I seldom revise each day''s lesson every evening.\nHirut: ______ (ትክክለኛውን ምላሽ ምረጡ)"},"tip":{"en":"Positive statement → so; negative statement (not, never, seldom, hardly) → neither. Match the helping verb.","am":"አዎንታዊ → so፤ አሉታዊ (not፣ never፣ seldom፣ hardly) → neither። አጋዥ ግሱን አዛምዱ።"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":1,"options":[{"en":"so do I","am":"so do I"},{"en":"neither do I","am":"neither do I"},{"en":"neither don''t I","am":"neither don''t I"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"\"Seldom\" is negative → neither do I (never \"neither don''t\").","am":"\"Seldom\" አሉታዊ ነው → neither do I።"}}],"answer":{"en":"neither do I","am":"neither do I"}}},{"id":"hw4","type":"choice","question":{"en":"Bejiga: My sister does not like a person who talks while eating.\nHirut: ______","am":"Bejiga: My sister does not like a person who talks while eating.\nHirut: ______ (ትክክለኛውን ምላሽ ምረጡ)"},"tip":{"en":"Positive statement → so; negative statement (not, never, seldom, hardly) → neither. Match the helping verb.","am":"አዎንታዊ → so፤ አሉታዊ (not፣ never፣ seldom፣ hardly) → neither። አጋዥ ግሱን አዛምዱ።"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":0,"options":[{"en":"neither does mine","am":"neither does mine"},{"en":"so does mine","am":"so does mine"},{"en":"neither does not mine","am":"neither does not mine"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Negative \"does not\" → neither does mine.","am":"አሉታዊ \"does not\" → neither does mine።"}}],"answer":{"en":"neither does mine","am":"neither does mine"}}},{"id":"hw5","type":"choice","question":{"en":"Bejiga: Kidus always visits the poor every month when he collects his salary.\nHirut: ______","am":"Bejiga: Kidus always visits the poor every month when he collects his salary.\nHirut: ______ (ትክክለኛውን ምላሽ ምረጡ)"},"tip":{"en":"Positive statement → so; negative statement (not, never, seldom, hardly) → neither. Match the helping verb.","am":"አዎንታዊ → so፤ አሉታዊ (not፣ never፣ seldom፣ hardly) → neither። አጋዥ ግሱን አዛምዱ።"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":1,"options":[{"en":"so is Hana","am":"so is Hana"},{"en":"so does Hana","am":"so does Hana"},{"en":"neither does Hana","am":"neither does Hana"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Positive, present simple (visits) → so does Hana.","am":"አዎንታዊ (visits) → so does Hana።"}}],"answer":{"en":"so does Hana","am":"so does Hana"}}}]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Short and long vowels', 'አጭርና ረጅም አናባቢዎች', 'languages',
     '[{"type":"paragraph","text":{"en":"English has **short vowels** and **long vowels**. A long vowel is held longer (written with **ː** in dictionaries). Changing the length can change the word: ship /ɪ/ – sheep /iː/.","am":"እንግሊዝኛ **አጭር አናባቢዎች (short vowels)** እና **ረጅም አናባቢዎች (long vowels)** አሉት። ረጅም አናባቢ ረዘም ብሎ ይነገራል (በመዝገበ ቃላት **ː** ይጻፋል)። ርዝመቱን መቀየር ቃሉን ሊቀይር ይችላል፦ ship /ɪ/ – sheep /iː/።"}},{"type":"table","headers":[{"en":"Sound","am":"ድምፅ"},{"en":"Short","am":"አጭር"},{"en":"Long","am":"ረጅም"}],"rows":[[{"en":"a","am":"a"},{"en":"lack /æ/, cat","am":"lack /æ/, cat"},{"en":"after /ɑː/, car","am":"after /ɑː/, car"}],[{"en":"i","am":"i"},{"en":"limit /ɪ/, ship, sit","am":"limit /ɪ/, ship, sit"},{"en":"beast /iː/, sheep, seat","am":"beast /iː/, sheep, seat"}],[{"en":"o","am":"o"},{"en":"long /ɒ/, not","am":"long /ɒ/, not"},{"en":"law /ɔː/, short","am":"law /ɔː/, short"}],[{"en":"u","am":"u"},{"en":"book /ʊ/, full","am":"book /ʊ/, full"},{"en":"food /uː/, fool","am":"food /uː/, fool"}]]},{"type":"tip","title":{"en":"Practise in pairs","am":"በጥንድ ተለማመዱ"},"text":{"en":"Say these minimal pairs aloud: **ship – sheep, sit – seat, full – fool, cat – cart, pull – pool**.","am":"እነዚህን ጥንዶች ጮክ ብላችሁ ተናገሩ፦ **ship – sheep, sit – seat, full – fool, cat – cart, pull – pool**።"}}]'::jsonb),
    (v_lesson_id, 2, 'Agreeing with SO', 'በSO መስማማት', 'list-checks',
     '[{"type":"keypoint","variant":"definition","title":{"en":"So + helping verb + subject","am":"So + አጋዥ ግስ + ባለቤት"},"text":{"en":"Use **so** to agree with a POSITIVE statement: it means \"... too\". \"Charlie likes chocolate.\" – \"**So do I.**\" (= I like chocolate too.)","am":"ከ**አዎንታዊ** ዓረፍተ ነገር ጋር ለመስማማት **so** ተጠቀሙ፤ \"... ደግሞ\" ማለት ነው። \"Charlie likes chocolate.\" – \"**So do I.**\" (= እኔም ቸኮሌት እወዳለሁ።)"}},{"type":"table","headers":[{"en":"Speaker A","am":"ተናጋሪ ሀ"},{"en":"Speaker B","am":"ተናጋሪ ለ"},{"en":"Meaning","am":"ትርጉም"}],"rows":[[{"en":"Emma lives in London.","am":"Emma lives in London."},{"en":"So does Amanda.","am":"So does Amanda."},{"en":"Amanda lives in London too.","am":"አማንዳም በለንደን ትኖራለች።"}],[{"en":"Alex can swim.","am":"Alex can swim."},{"en":"So can Jenny.","am":"So can Jenny."},{"en":"Jenny can swim too.","am":"ጄኒም መዋኘት ትችላለች።"}],[{"en":"Pedro is good at sports.","am":"Pedro is good at sports."},{"en":"So is Rafael.","am":"So is Rafael."},{"en":"Rafael is good at sports too.","am":"ራፋኤልም በስፖርት ጎበዝ ነው።"}],[{"en":"Our teachers are very strict.","am":"Our teachers are very strict."},{"en":"So are ours.","am":"So are ours."},{"en":"Our teachers are strict too.","am":"የእኛም መምህራን ጥብቅ ናቸው።"}],[{"en":"Enzo would love to work in Paris.","am":"Enzo would love to work in Paris."},{"en":"So would I.","am":"So would I."},{"en":"I would love it too.","am":"እኔም ደስ ይለኛል።"}],[{"en":"Alex will be angry.","am":"Alex will be angry."},{"en":"So will I.","am":"So will I."},{"en":"I will be angry too.","am":"እኔም እናደዳለሁ።"}]]},{"type":"keypoint","variant":"important","title":{"en":"Match the helping verb","am":"አጋዥ ግሱን አዛምዱ"},"text":{"en":"Use the helping verb of the first sentence: is → **so is**, can → **so can**, has → **so has**. If there is no helping verb, use **do / does / did**: \"He works hard\" → \"So **does** she\"; \"I went\" → \"So **did** I\".","am":"የመጀመሪያውን ዓረፍተ ነገር አጋዥ ግስ ተጠቀሙ፦ is → **so is**፣ can → **so can**፣ has → **so has**። አጋዥ ግስ ከሌለ **do / does / did**፦ \"He works hard\" → \"So **does** she\"፤ \"I went\" → \"So **did** I\"።"}}]'::jsonb),
    (v_lesson_id, 3, 'Agreeing with NEITHER (NOR)', 'በNEITHER (NOR) መስማማት', 'git-branch',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Neither + helping verb + subject","am":"Neither + አጋዥ ግስ + ባለቤት"},"text":{"en":"Use **neither** (or **nor**) to agree with a NEGATIVE statement: it means \"... not either\". Neither is already negative, so the verb after it is POSITIVE: \"Neither **do** I\" (NOT \"Neither don''t I\").","am":"ከ**አሉታዊ** ዓረፍተ ነገር ጋር ለመስማማት **neither** (ወይም **nor**) ተጠቀሙ፤ \"... ደግሞ አይደለም\" ማለት ነው። Neither ራሱ አሉታዊ ስለሆነ ከኋላው ያለው ግስ አዎንታዊ ነው፦ \"Neither **do** I\" (\"Neither don''t I\" አይደለም)።"}},{"type":"table","headers":[{"en":"Speaker A","am":"ተናጋሪ ሀ"},{"en":"Speaker B","am":"ተናጋሪ ለ"},{"en":"Meaning","am":"ትርጉም"}],"rows":[[{"en":"Sam doesn''t want to go out.","am":"Sam doesn''t want to go out."},{"en":"Neither do I.","am":"Neither do I."},{"en":"I don''t want to go out either.","am":"እኔም መውጣት አልፈልግም።"}],[{"en":"Wendy can''t cook.","am":"Wendy can''t cook."},{"en":"Neither can I.","am":"Neither can I."},{"en":"I can''t cook either.","am":"እኔም ማብሰል አልችልም።"}],[{"en":"Jason doesn''t have a ticket.","am":"Jason doesn''t have a ticket."},{"en":"Neither does Tom.","am":"Neither does Tom."},{"en":"Tom doesn''t have one either.","am":"ቶምም የለውም።"}],[{"en":"Peter hasn''t finished yet.","am":"Peter hasn''t finished yet."},{"en":"Neither has James.","am":"Neither has James."},{"en":"James hasn''t finished either.","am":"ጄምስም አልጨረሰም።"}],[{"en":"Meg couldn''t come today.","am":"Meg couldn''t come today."},{"en":"Neither could Amy.","am":"Neither could Amy."},{"en":"Amy couldn''t come either.","am":"ኤሚም መምጣት አልቻለችም።"}],[{"en":"Dad won''t pay attention.","am":"Dad won''t pay attention."},{"en":"Nor will Mum.","am":"Nor will Mum."},{"en":"Mum won''t pay attention either.","am":"እማማም ትኩረት አትሰጥም።"}]]},{"type":"keypoint","variant":"important","title":{"en":"Hidden negatives","am":"የተደበቁ አሉታዊዎች"},"text":{"en":"**hardly, seldom, rarely, never, scarcely** make a statement negative, so we answer with **neither**: \"My friend hardly speaks French.\" – \"**Neither do I.**\" Informal answers: \"Me too.\" (positive) / \"Me neither.\" (negative).","am":"**hardly፣ seldom፣ rarely፣ never፣ scarcely** ዓረፍተ ነገሩን አሉታዊ ያደርጋሉ፤ ስለዚህ በ**neither** እንመልሳለን፦ \"My friend hardly speaks French.\" – \"**Neither do I.**\" መደበኛ ያልሆኑ መልሶች፦ \"Me too.\" (አዎንታዊ) / \"Me neither.\" (አሉታዊ)።"}}]'::jsonb),
    (v_lesson_id, 4, 'Making an apology', 'ይቅርታ መጠየቅ', 'users',
     '[{"type":"paragraph","text":{"en":"**Apologizing** is hard because we must admit that we did something wrong. A good apology recognizes the mistake and takes full responsibility. We **apologize to** a person **for** something: \"I must apologize to Mathewos for my late arrival.\"","am":"**ይቅርታ መጠየቅ (apologizing)** ከባድ ነው፤ ምክንያቱም ስሕተት እንደሠራን ማመን አለብን። ጥሩ ይቅርታ ስሕተቱን ያውቃል፣ ሙሉ ኃላፊነትም ይወስዳል። ለአንድ ሰው (**to**) ስለ አንድ ነገር (**for**) ይቅርታ እንጠይቃለን፦ \"I must apologize to Mathewos for my late arrival.\""}},{"type":"terms","title":{"en":"Expressions for apologizing","am":"ይቅርታ ለመጠየቅ የሚያገለግሉ አገላለጾች"},"items":[{"en":"I''m (so / terribly) sorry for / about ...","am":"I''m (so / terribly) sorry for / about ... (ስለ ... በጣም አዝናለሁ)"},{"en":"I apologize for ... / Please accept my apologies.","am":"I apologize for ... / Please accept my apologies. (ስለ ... ይቅርታ እጠይቃለሁ)"},{"en":"Please forgive me for ... (+ -ing)","am":"Please forgive me for ... (+ -ing) (ስለ ... ይቅር በሉኝ)"},{"en":"It was my fault. / I didn''t mean to ...","am":"It was my fault. / I didn''t mean to ... (የእኔ ጥፋት ነው። / ሆን ብዬ አይደለም)"},{"en":"I owe you an apology.","am":"I owe you an apology. (ይቅርታ እዳ አለብኝ)"},{"en":"It won''t happen again. / I''ll be more careful.","am":"It won''t happen again. / I''ll be more careful. (ዳግመኛ አይደገምም። / የበለጠ እጠነቀቃለሁ)"}]},{"type":"list","items":[{"en":"Say sorry → admit the mistake → explain briefly → promise / offer to fix it.","am":"ይቅርታ ጠይቁ → ስሕተቱን እመኑ → በአጭሩ አብራሩ → ቃል ግቡ / ለማስተካከል አቅርቡ።"}]}]'::jsonb),
    (v_lesson_id, 5, 'Accepting an apology and practice', 'ይቅርታ መቀበልና ልምምድ', 'quote',
     '[{"type":"terms","title":{"en":"Expressions for accepting an apology","am":"ይቅርታ ለመቀበል የሚያገለግሉ አገላለጾች"},"items":[{"en":"That''s all right. / That''s OK.","am":"That''s all right. / That''s OK. (ችግር የለም)"},{"en":"Never mind. / Forget it.","am":"Never mind. / Forget it. (ግድ የለም / ተወው)"},{"en":"Don''t worry about it.","am":"Don''t worry about it. (አትጨነቅ/አትጨነቂ)"},{"en":"No problem. / No harm done.","am":"No problem. / No harm done. (ምንም ችግር የለም)"},{"en":"Apology accepted.","am":"Apology accepted. (ይቅርታህ/ሽ ተቀብያለሁ)"},{"en":"It''s not your fault.","am":"It''s not your fault. (ያንተ/ያንቺ ጥፋት አይደለም)"}]},{"type":"example","title":{"en":"Situation: you stepped on a colleague''s phone","am":"ሁኔታ፦ የሥራ ባልደረባን ስልክ ረገጣችሁ"},"text":{"en":"**You:** I''m terribly sorry! I didn''t see your phone on the floor and I stepped on it. It was my fault. I''ll pay for the repair, and I promise I''ll be more careful.\n**Colleague:** Don''t worry about it. Accidents happen.","am":"**You:** I''m terribly sorry! I didn''t see your phone on the floor and I stepped on it. It was my fault. I''ll pay for the repair, and I promise I''ll be more careful.\n**Colleague:** Don''t worry about it. Accidents happen.\n(ይቅርታ መጠየቅ፣ ማብራራት፣ ኃላፊነት መውሰድና ቃል መግባት፤ ከዚያ መቀበል።)"}},{"type":"tip","title":{"en":"Exam tip","am":"የፈተና ምክር"},"text":{"en":"\"Thank you\" and \"You''re welcome\" are NOT replies to an apology. Reply to \"I''m sorry\" with \"That''s all right / Never mind / No problem\".","am":"\"Thank you\" እና \"You''re welcome\" ለይቅርታ መልስ አይደሉም። ለ\"I''m sorry\" በ\"That''s all right / Never mind / No problem\" መልሱ።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Speaking: Vowel Sounds, So and Neither, Apologizing', 'ፈተና፦ ንግግር፦ የአናባቢ ድምፆች፣ So እና Neither፣ ይቅርታ መጠየቅ', 'National-exam style: choose the best answer (A–D).', 'የብሔራዊ ፈተና ዓይነት፦ ትክክለኛውን መልስ (A–D) ምረጡ።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which word has a LONG vowel sound?', 'ረጅም አናባቢ ያለው ቃል የትኛው ነው?',
     array['ship', 'sit', 'beast', 'limit']::text[],
     array['ship', 'sit', 'beast', 'limit']::text[],
     2, null, '[]'::jsonb, null,
     'beast /iː/ is long; ship, sit, limit have short /ɪ/.', 'beast /iː/ ረጅም ነው፤ ሌሎቹ አጭር /ɪ/ አላቸው።'),
    (v_quiz_id, 2, 'choice', false, 'Which pair differs only in vowel length?', 'በአናባቢ ርዝመት ብቻ የሚለያዩት ጥንዶች የትኞቹ ናቸው?',
     array['cat – dog', 'full – fool', 'book – pen', 'sit – stand']::text[],
     array['cat – dog', 'full – fool', 'book – pen', 'sit – stand']::text[],
     1, null, '[]'::jsonb, null,
     'full /ʊ/ – fool /uː/: short vs long u.', 'full /ʊ/ – fool /uː/፦ አጭርና ረጅም u።'),
    (v_quiz_id, 3, 'choice', false, 'A: "I love Ethiopian coffee." B: "_____"', 'A: "I love Ethiopian coffee." B: "_____"',
     array['So do I.', 'Neither do I.', 'So am I.', 'Neither am I.']::text[],
     array['So do I.', 'Neither do I.', 'So am I.', 'Neither am I.']::text[],
     0, null, '[]'::jsonb, null,
     'Positive, present simple (love) → So do I.', 'አዎንታዊ (love) → So do I።'),
    (v_quiz_id, 4, 'choice', false, 'A: "I can''t swim." B: "_____"', 'A: "I can''t swim." B: "_____"',
     array['So can I.', 'Neither can I.', 'Neither can''t I.', 'So can''t I.']::text[],
     array['So can I.', 'Neither can I.', 'Neither can''t I.', 'So can''t I.']::text[],
     1, null, '[]'::jsonb, null,
     'Negative with can''t → Neither can I (positive verb after neither).', 'አሉታዊ can''t → Neither can I።'),
    (v_quiz_id, 5, 'choice', false, 'A: "Pedro is good at sports." B: "_____ Rafael."', 'A: "Pedro is good at sports." B: "_____ Rafael."',
     array['So is', 'So does', 'Neither is', 'So has']::text[],
     array['So is', 'So does', 'Neither is', 'So has']::text[],
     0, null, '[]'::jsonb, null,
     'The verb is "is" → So is Rafael.', 'ግሱ "is" ነው → So is Rafael።'),
    (v_quiz_id, 6, 'choice', false, 'A: "Peter hasn''t finished yet." B: "_____ James."', 'A: "Peter hasn''t finished yet." B: "_____ James."',
     array['Neither has', 'Neither hasn''t', 'So has', 'Neither does']::text[],
     array['Neither has', 'Neither hasn''t', 'So has', 'Neither does']::text[],
     0, null, '[]'::jsonb, null,
     'Negative with hasn''t → Neither has James.', 'አሉታዊ hasn''t → Neither has James።'),
    (v_quiz_id, 7, 'choice', false, 'John: "My friend hardly speaks any French words." Emily: "_____"', 'John: "My friend hardly speaks any French words." Emily: "_____"',
     array['So do I.', 'So does mine.', 'Neither do I.', 'Neither don''t I.']::text[],
     array['So do I.', 'So does mine.', 'Neither do I.', 'Neither don''t I.']::text[],
     2, null, '[]'::jsonb, null,
     '"Hardly" is negative → Neither do I.', '"Hardly" አሉታዊ ነው → Neither do I።'),
    (v_quiz_id, 8, 'choice', false, 'A: "We went to Hawassa last weekend." B: "_____"', 'A: "We went to Hawassa last weekend." B: "_____"',
     array['Neither did we.', 'So do we.', 'So went we.', 'So did we.']::text[],
     array['Neither did we.', 'So do we.', 'So went we.', 'So did we.']::text[],
     3, null, '[]'::jsonb, null,
     'Positive, past simple (went) → So did we.', 'አዎንታዊ ያለፈ (went) → So did we።'),
    (v_quiz_id, 9, 'choice', false, 'Which response is WRONG?', 'የትኛው ምላሽ ስሕተት ነው?',
     array['Neither don''t they.', 'Nor can she.', 'Neither do I.', 'So will I.']::text[],
     array['Neither don''t they.', 'Nor can she.', 'Neither do I.', 'So will I.']::text[],
     0, null, '[]'::jsonb, null,
     'After neither the verb must be positive: "Neither do they".', 'ከneither በኋላ ግሱ አዎንታዊ መሆን አለበት።'),
    (v_quiz_id, 10, 'choice', false, 'A: "Alex will be angry." B: "_____"', 'A: "Alex will be angry." B: "_____"',
     array['So am I.', 'So will I.', 'So do I.', 'Neither will I.']::text[],
     array['So am I.', 'So will I.', 'So do I.', 'Neither will I.']::text[],
     1, null, '[]'::jsonb, null,
     'Positive with "will" → So will I.', 'አዎንታዊ "will" → So will I።'),
    (v_quiz_id, 11, 'choice', false, '"Neither do I" means the same as ...', '"Neither do I" means the same as ...',
     array['Me neither.', 'Me too.', 'I agree with you strongly.', 'I am sorry.']::text[],
     array['Me neither.', 'Me too.', 'I agree with you strongly.', 'I am sorry.']::text[],
     0, null, '[]'::jsonb, null,
     'Neither do I = I don''t either = Me neither (informal).', 'Neither do I = Me neither።'),
    (v_quiz_id, 12, 'choice', false, 'You arrived late to class. What do you say to the teacher?', 'ለክፍል አርፍዳችሁ መጣችሁ። ለመምህሩ ምን ትላላችሁ?',
     array['You''re welcome.', 'Never mind.', 'I''m sorry for being late.', 'Congratulations!']::text[],
     array['You''re welcome.', 'Never mind.', 'I''m sorry for being late.', 'Congratulations!']::text[],
     2, null, '[]'::jsonb, null,
     'Making an apology: I''m sorry for + -ing.', 'ይቅርታ መጠየቅ፦ I''m sorry for + -ing።'),
    (v_quiz_id, 13, 'choice', false, 'A: "I''m so sorry I broke your pen." B: "_____"', 'A: "I''m so sorry I broke your pen." B: "_____"',
     array['You''re welcome.', 'That''s all right. Don''t worry about it.', 'Thank you very much.', 'I apologize.']::text[],
     array['You''re welcome.', 'That''s all right. Don''t worry about it.', 'Thank you very much.', 'I apologize.']::text[],
     1, null, '[]'::jsonb, null,
     'We accept an apology with "That''s all right / Don''t worry about it".', 'ይቅርታን በ"That''s all right / Don''t worry about it" እንቀበላለን።'),
    (v_quiz_id, 14, 'choice', false, 'Choose the correct sentence.', 'ትክክለኛውን ዓረፍተ ነገር ምረጡ።',
     array['I must apologize Mathewos for my late arrival.', 'I must apologize to Mathewos for my late arrival.', 'I must apologize for Mathewos to my late arrival.', 'I must apologize to Mathewos about to arrive late.']::text[],
     array['I must apologize Mathewos for my late arrival.', 'I must apologize to Mathewos for my late arrival.', 'I must apologize for Mathewos to my late arrival.', 'I must apologize to Mathewos about to arrive late.']::text[],
     1, null, '[]'::jsonb, null,
     'apologize TO a person FOR something.', 'apologize TO ሰው FOR ነገር።'),
    (v_quiz_id, 15, 'choice', false, 'Which is NOT an expression for accepting an apology?', 'ይቅርታ ለመቀበል የማያገለግለው የትኛው ነው?',
     array['Never mind.', 'No problem.', 'Forget it.', 'Please forgive me.']::text[],
     array['Never mind.', 'No problem.', 'Forget it.', 'Please forgive me.']::text[],
     3, null, '[]'::jsonb, null,
     '"Please forgive me" is used to MAKE an apology, not to accept one.', '"Please forgive me" ይቅርታ ለመጠየቅ እንጂ ለመቀበል አይደለም።'),
    (v_quiz_id, 16, 'choice', false, 'You took Mr. Tullu''s phone by mistake. The best apology is ...', 'የአቶ ቱሉን ስልክ በስሕተት ወሰዳችሁ። ምርጡ ይቅርታ ...',
     array['It''s your fault, not mine.', 'I''m terribly sorry, Mr. Tullu. I thought it was mine. Here it is.', 'Thank you for your phone.', 'Never mind, Mr. Tullu.']::text[],
     array['It''s your fault, not mine.', 'I''m terribly sorry, Mr. Tullu. I thought it was mine. Here it is.', 'Thank you for your phone.', 'Never mind, Mr. Tullu.']::text[],
     1, null, '[]'::jsonb, null,
     'It says sorry, explains the mistake and gives the phone back.', 'ይቅርታ ይጠይቃል፣ ስሕተቱን ያብራራል፣ ስልኩን ይመልሳል።'),
    (v_quiz_id, 17, 'choice', false, 'A: "I didn''t mean to hurt you. It won''t happen again." What is A doing?', 'ተናጋሪ A ምን እያደረገ ነው?',
     array['Accepting an apology', 'Asking for permission', 'Giving an opinion', 'Apologizing']::text[],
     array['Accepting an apology', 'Asking for permission', 'Giving an opinion', 'Apologizing']::text[],
     3, null, '[]'::jsonb, null,
     '"I didn''t mean to... It won''t happen again" are apology expressions.', 'እነዚህ የይቅርታ መጠየቂያ አገላለጾች ናቸው።'),
    (v_quiz_id, 18, 'choice', false, 'A: "Our teachers are very strict." B: "_____"', 'A: "Our teachers are very strict." B: "_____"',
     array['So are ours.', 'So do ours.', 'So is ours.', 'Neither are ours.']::text[],
     array['So are ours.', 'So do ours.', 'So is ours.', 'Neither are ours.']::text[],
     0, null, '[]'::jsonb, null,
     'Positive with "are" and plural → So are ours.', 'አዎንታዊ "are" ብዙ ቁጥር → So are ours።');
end
$migration$;
