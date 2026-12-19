-- Lesson 3.8 Vocabulary: Guessing Meaning from Context and Phrasal Verbs with "Let"
-- english / grade 9 / Unit Three
-- Generated from content/lessons/english/grade-9/unit-3/3-8.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  values (v_grade_id, 3, 'unit-3', 'Unit Three', 'ምዕራፍ ሦስት', 'Traffic Accidents', 'የትራፊክ አደጋዎች', 'Causes, consequences and solutions of road traffic accidents, with listening, reading, grammar, speaking and writing skills.', 'የመንገድ ትራፊክ አደጋዎች መንስኤዎች፣ ውጤቶችና መፍትሔዎች፤ ከማዳመጥ፣ ንባብ፣ ሰዋስው፣ ንግግርና ጽሑፍ ክህሎቶች ጋር።')
  on conflict (grade_id, number) do nothing;
  select id into v_unit_id from public.units where grade_id = v_grade_id and number = 3;

  -- Never duplicate a lesson.
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '3.8') then
    raise exception 'Lesson 3.8 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '3.8', '3-8', 8, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '3-8', sort_order = 8, section_code = '3.8',
    section_title_en = 'Vocabulary: Guessing Meaning from Context and Phrasal Verbs with "Let"', section_title_am = 'ቃላት፦ ትርጉምን ከዐውድ መገመትና "Let" ያላቸው ሐረጋዊ ግሶች',
    title_en = 'Vocabulary: Guessing Meaning from Context and Phrasal Verbs with "Let"', title_am = 'ቃላት፦ ትርጉምን ከዐውድ መገመትና "Let" ያላቸው ሐረጋዊ ግሶች',
    summary_en = 'Use clues around a new word (definition, synonym, contrast, example) to guess its meaning, and learn the phrasal verbs let on, let out, let up, let down, let in, let off and let by.', summary_am = 'በአዲስ ቃል ዙሪያ ያሉ ፍንጮችን (ትርጉም፣ ተመሳሳይ፣ ተቃራኒ፣ ምሳሌ) ተጠቅሞ ትርጉሙን መገመት፣ እና let on፣ let out፣ let up፣ let down፣ let in፣ let off፣ let by ሐረጋዊ ግሶችን መማር።',
    minutes = 10, main_topics = '[{"title":{"en":"Context clues","am":"የዐውድ ፍንጮች"},"points":[{"en":"Definition (is, means), synonym (or, that is, dash), antonym (but, unlike), example (such as), general sense (because, so).","am":"ትርጉም (is፣ means)፣ ተመሳሳይ (or፣ that is፣ ሰረዝ)፣ ተቃራኒ (but፣ unlike)፣ ምሳሌ (such as)፣ አጠቃላይ ትርጉም (because፣ so)።"},{"en":"Test your guess: put it in place of the word.","am":"ግምታችሁን በቃሉ ቦታ አስገብታችሁ ፈትኑ።"},{"en":"nebulous = unclear; pseudonym = false name; austere = plain; franchise = right to sell a company''s products; hyperactive = too active; celestial = of the sky.","am":"nebulous = ግልጽ ያልሆነ፤ pseudonym = የብዕር ስም፤ austere = ቀላል፤ franchise = የመሸጥ መብት፤ hyperactive = ከመጠን በላይ ንቁ፤ celestial = የሰማይ።"}]},{"title":{"en":"Phrasal verbs with LET","am":"LET ያላቸው ሐረጋዊ ግሶች"},"points":[{"en":"let on = reveal a secret; let out = allow to leave; let up = stop / weaken.","am":"let on = ምስጢር መናገር፤ let out = እንዲወጡ መፍቀድ፤ let up = ማቆም / መቀነስ።"},{"en":"let down = disappoint (or make clothes longer); let in = allow to enter.","am":"let down = ማሳዘን (ወይም ልብስ ማስረዘም)፤ let in = እንዲገባ መፍቀድ።"},{"en":"let off = not punish; let by = allow to pass.","am":"let off = አለመቅጣት፤ let by = እንዲያልፍ መፍቀድ።"},{"en":"Pronoun goes in the middle: let him off, let me down.","am":"ተውላጠ ስም መሃል ላይ፦ let him off፣ let me down።"}]}]'::jsonb, glossary = '[{"term":{"en":"contextual guessing","am":"ከዐውድ መገመት"},"definition":{"en":"Finding the meaning of a new word from the words around it.","am":"የአዲስ ቃልን ትርጉም በዙሪያው ካሉ ቃላት ማግኘት።"}},{"term":{"en":"context","am":"ዐውድ"},"definition":{"en":"The words, sentences and situation around a word.","am":"በአንድ ቃል ዙሪያ ያሉ ቃላት፣ ዓረፍተ ነገሮችና ሁኔታ።"}},{"term":{"en":"phrasal verb","am":"ሐረጋዊ ግስ"},"definition":{"en":"A verb + particle (up, down, in, out...) with a new meaning, e.g. let down = disappoint.","am":"ግስ + particle (up፣ down፣ in፣ out...) አዲስ ትርጉም ያለው፤ ለምሳሌ let down = ማሳዘን።"}},{"term":{"en":"particle","am":"ተጓዳኝ ቃል"},"definition":{"en":"The small word (up, down, on, off, in, out, by) in a phrasal verb.","am":"በሐረጋዊ ግስ ውስጥ ያለ ትንሽ ቃል (up፣ down፣ on፣ off፣ in፣ out፣ by)።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'What is contextual guessing?', 'ከዐውድ መገመት ምንድን ነው?', 'brain',
     '[{"type":"paragraph","text":{"en":"You cannot learn every word, and in the exam there is no dictionary. **Contextual guessing** means using the words and sentences around a new word (its **context**) to find its meaning.","am":"ሁሉንም ቃል መማር አትችሉም፤ በፈተናም መዝገበ ቃላት የለም። **ከዐውድ መገመት (contextual guessing)** ማለት በአዲሱ ቃል ዙሪያ ያሉትን ቃላትና ዓረፍተ ነገሮች (**ዐውዱን / context**) ተጠቅሞ ትርጉሙን ማግኘት ነው።"}},{"type":"list","ordered":true,"items":[{"en":"Read the whole sentence (and the one before and after).","am":"ዓረፍተ ነገሩን በሙሉ (ከፊቱና ከኋላው ያለውን ጭምር) አንብቡ።"},{"en":"Decide the word type: noun, verb, adjective?","am":"የቃሉን ዓይነት ወስኑ፦ ስም፣ ግስ፣ ቅጽል?"},{"en":"Look for a clue word (is, or, but, such as, because).","am":"ፍንጭ ቃል ፈልጉ (is፣ or፣ but፣ such as፣ because)።"},{"en":"Put your guess in place of the word: does the sentence still make sense?","am":"ግምታችሁን በቃሉ ቦታ አስገቡ፦ ዓረፍተ ነገሩ አሁንም ትርጉም ይሰጣል?"}]}]'::jsonb),
    (v_lesson_id, 2, 'Five kinds of context clues', 'አምስት ዓይነት የዐውድ ፍንጮች', 'search',
     '[{"type":"points","items":[{"icon":"book-open","title":{"en":"Definition","am":"ትርጉም"},"text":{"en":"The sentence explains the word: **is, means, refers to**. \"A **franchise** is a business arrangement in which ...\"","am":"ዓረፍተ ነገሩ ቃሉን ያብራራል፦ **is፣ means፣ refers to**። \"A **franchise** is a business arrangement in which ...\""}},{"icon":"layers","title":{"en":"Synonym (restatement)","am":"ተመሳሳይ ቃል"},"text":{"en":"A word with the same meaning: **or, that is, commas, dashes**. \"austere styles – their clothing and homes are plain\"","am":"ተመሳሳይ ትርጉም ያለው ቃል፦ **or፣ that is፣ ኮማ፣ ሰረዝ**። \"austere styles – their clothing and homes are plain\""}},{"icon":"scale","title":{"en":"Antonym (contrast)","am":"ተቃራኒ"},"text":{"en":"An opposite idea: **but, however, unlike, whereas**. \"Unlike his **hyperactive** brother, Abel sits quietly.\"","am":"ተቃራኒ ሐሳብ፦ **but፣ however፣ unlike፣ whereas**። \"Unlike his **hyperactive** brother, Abel sits quietly.\""}},{"icon":"list-checks","title":{"en":"Example","am":"ምሳሌ"},"text":{"en":"Examples show the meaning: **such as, for example, like**. \"**celestial** bodies such as the sun, the moon and the stars\"","am":"ምሳሌዎች ትርጉሙን ያሳያሉ፦ **such as፣ for example፣ like**። \"**celestial** bodies such as the sun, the moon and the stars\""}},{"icon":"lightbulb","title":{"en":"General sense (cause/result)","am":"አጠቃላይ ትርጉም"},"text":{"en":"The situation tells you: **because, so, as a result**. \"Because the explanation was **nebulous**, students asked him to make himself clear.\"","am":"ሁኔታው ይነግራችኋል፦ **because፣ so፣ as a result**። \"Because the explanation was **nebulous**, students asked him to make himself clear.\""}}]}]'::jsonb),
    (v_lesson_id, 3, 'Module words: practice', 'የሞጁሉ ቃላት፦ ልምምድ', 'pen-line',
     '[{"type":"table","headers":[{"en":"Word","am":"ቃል"},{"en":"Clue in the sentence","am":"በዓረፍተ ነገሩ ያለ ፍንጭ"},{"en":"Meaning","am":"ትርጉም"}],"rows":[[{"en":"nebulous","am":"nebulous"},{"en":"\"students asked him to make himself clear\"","am":"\"ግልጽ እንዲያደርግ ጠየቁት\""},{"en":"unclear, vague","am":"ግልጽ ያልሆነ"}],[{"en":"pseudonym","am":"pseudonym"},{"en":"\"writers usually use false names\"","am":"\"ጸሐፊዎች የውሸት ስም ይጠቀማሉ\""},{"en":"a false name used by a writer (pen name)","am":"የብዕር ስም"}],[{"en":"austere","am":"austere"},{"en":"\"their clothing and homes are plain\"","am":"\"ልብሳቸውና ቤታቸው ቀላል ነው\""},{"en":"plain, simple, without decoration","am":"ቀላል፣ ያልተጌጠ"}],[{"en":"franchise","am":"franchise"},{"en":"\"a business arrangement ... rights from a larger company to sell\"","am":"\"ከትልቅ ኩባንያ የመሸጥ መብት\""},{"en":"the right to sell a company''s products under its name","am":"የኩባንያን ምርት በስሙ የመሸጥ መብት"}],[{"en":"hyperactive","am":"hyperactive"},{"en":"\"cannot sit still for a minute\"","am":"\"ለደቂቃ ዝም ብሎ መቀመጥ አይችልም\""},{"en":"too active, always moving","am":"ከመጠን በላይ ንቁ"}],[{"en":"celestial","am":"celestial"},{"en":"\"the sun, the moon and the stars\"","am":"\"ፀሐይ፣ ጨረቃና ከዋክብት\""},{"en":"of the sky or heavens","am":"የሰማይ"}]]},{"type":"tip","title":{"en":"Word parts help too","am":"የቃል ክፍሎችም ይረዳሉ"},"text":{"en":"**pseudo-** = false (pseudonym = false name). **hyper-** = too much (hyperactive). **un- / in- / dis-** = not. **-less** = without (careless).","am":"**pseudo-** = ሐሰተኛ (pseudonym = የውሸት ስም)። **hyper-** = ከመጠን በላይ (hyperactive)። **un- / in- / dis-** = አይደለም። **-less** = የሌለው (careless)።"}}]'::jsonb),
    (v_lesson_id, 4, 'What is a phrasal verb?', 'ሐረጋዊ ግስ ምንድን ነው?', 'git-branch',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Phrasal verb","am":"ሐረጋዊ ግስ (Phrasal verb)"},"text":{"en":"A **phrasal verb** is a verb + a small word (**particle**) like up, down, in, out, on, off, by. Together they have a NEW meaning: \"let down\" is not \"let\" + \"down\"; it means \"disappoint\".","am":"**ሐረጋዊ ግስ (phrasal verb)** ግስ + ትንሽ ቃል (**particle**) እንደ up፣ down፣ in፣ out፣ on፣ off፣ by ነው። በአንድ ላይ አዲስ ትርጉም አላቸው፦ \"let down\" \"let\" + \"down\" አይደለም፤ \"ማሳዘን\" ማለት ነው።"}},{"type":"example","title":{"en":"Separable phrasal verbs","am":"የሚለያዩ ሐረጋዊ ግሶች"},"text":{"en":"Many phrasal verbs can take the object in the middle: \"let **the cat** out\" / \"let out **the cat**\". With a pronoun, the pronoun MUST go in the middle: \"let **him** off\" (NOT \"let off him\").","am":"ብዙ ሐረጋዊ ግሶች ተሳቢውን መሃል ላይ ሊወስዱ ይችላሉ፦ \"let **the cat** out\" / \"let out **the cat**\"። ተውላጠ ስም ከሆነ ግን መሃል ላይ መሆን አለበት፦ \"let **him** off\" (\"let off him\" አይደለም)።"}},{"type":"tip","title":{"en":"Guess from context","am":"ከዐውድ ገምቱ"},"text":{"en":"Phrasal verbs are guessed like new words: look at the sentence. \"The rain shows no sign of **letting up**\" → the rain is not stopping → let up = stop / become weaker.","am":"ሐረጋዊ ግሶችም እንደ አዲስ ቃላት ከዐውድ ይገመታሉ። \"The rain shows no sign of **letting up**\" → ዝናቡ አላቆመም → let up = ማቆም / መቀነስ።"}}]'::jsonb),
    (v_lesson_id, 5, 'Phrasal verbs with LET', 'LET ያላቸው ሐረጋዊ ግሶች', 'list-checks',
     '[{"type":"table","headers":[{"en":"Phrasal verb","am":"ሐረጋዊ ግስ"},{"en":"Meaning","am":"ትርጉም"},{"en":"Example (from the module)","am":"ምሳሌ (ከሞጁሉ)"}],"rows":[[{"en":"let on","am":"let on"},{"en":"tell a secret, show that you know","am":"ምስጢር መናገር፣ እንደምታውቁ ማሳየት"},{"en":"She never let on that she had a boyfriend.","am":"She never let on that she had a boyfriend."}],[{"en":"let out","am":"let out"},{"en":"allow to leave; release","am":"እንዲወጡ መፍቀድ፣ መልቀቅ"},{"en":"The students were let out of the school early.","am":"The students were let out of the school early."}],[{"en":"let up","am":"let up"},{"en":"stop or become less strong","am":"ማቆም ወይም መቀነስ"},{"en":"The rain shows no sign of letting up.","am":"The rain shows no sign of letting up."}],[{"en":"let down","am":"let down"},{"en":"disappoint; also make a dress longer","am":"ማሳዘን፤ ልብስን ማስረዘም"},{"en":"I promised to meet him and I will not let him down. / I need to let down this dress; it is too short.","am":"I promised to meet him and I will not let him down. / I need to let down this dress; it is too short."}],[{"en":"let in","am":"let in"},{"en":"allow to enter","am":"እንዲገባ መፍቀድ"},{"en":"He opened the window to let in the air.","am":"He opened the window to let in the air."}],[{"en":"let off","am":"let off"},{"en":"not punish","am":"አለመቅጣት፣ መተው"},{"en":"The police officer let him off without arresting him.","am":"The police officer let him off without arresting him."}],[{"en":"let by","am":"let by"},{"en":"allow to pass","am":"እንዲያልፍ መፍቀድ"},{"en":"Let''s move to the side and let them by.","am":"Let''s move to the side and let them by."}]]}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Vocabulary: Guessing Meaning from Context and Phrasal Verbs with "Let"', 'ፈተና፦ ቃላት፦ ትርጉምን ከዐውድ መገመትና "Let" ያላቸው ሐረጋዊ ግሶች', 'National-exam style: choose the best answer (A–D).', 'የብሔራዊ ፈተና ዓይነት፦ ትክክለኛውን መልስ (A–D) ምረጡ።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, '"Because the teacher''s explanation was **nebulous**, many students asked him to make himself clear." Nebulous means ...', '"Because the teacher''s explanation was **nebulous**, many students asked him to make himself clear." Nebulous means ...',
     array['very clear', 'very long', 'unclear', 'funny']::text[],
     array['very clear', 'very long', 'unclear', 'funny']::text[],
     2, null, '[]'::jsonb, null,
     'Students asked him to be clear, so his explanation was not clear: nebulous = unclear, vague.', 'ተማሪዎች ግልጽ እንዲያደርግ ጠየቁ፤ ስለዚህ nebulous = ግልጽ ያልሆነ።'),
    (v_quiz_id, 2, 'choice', false, '"The Sudanese people prefer **austere** styles – their clothing and homes are plain." Austere means ...', '"The Sudanese people prefer **austere** styles – their clothing and homes are plain." Austere means ...',
     array['colourful', 'simple and plain', 'expensive', 'modern']::text[],
     array['colourful', 'simple and plain', 'expensive', 'modern']::text[],
     1, null, '[]'::jsonb, null,
     'The dash introduces a restatement: "plain". Austere = simple, without decoration.', 'ሰረዙ ተመሳሳይ ትርጉም ያስተዋውቃል፦ "plain"። Austere = ቀላል።'),
    (v_quiz_id, 3, 'choice', false, '"Girma was not the first writer to use the **pseudonym** ''Forefinger.'' Newspaper writers usually use false names." A pseudonym is ...', '"Girma was not the first writer to use the **pseudonym** ''Forefinger.'' Newspaper writers usually use false names." A pseudonym is ...',
     array['a real family name', 'a false name used by a writer', 'a newspaper', 'a short story']::text[],
     array['a real family name', 'a false name used by a writer', 'a newspaper', 'a short story']::text[],
     1, null, '[]'::jsonb, null,
     'The next sentence gives the clue: "false names". Pseudo- = false.', 'ቀጣዩ ዓረፍተ ነገር ፍንጭ ይሰጣል፦ "false names"። Pseudo- = ሐሰተኛ።'),
    (v_quiz_id, 4, 'choice', false, '"A **franchise** is a business arrangement in which a person obtains rights from a larger company to sell a product or service." Which type of context clue is used?', 'ምን ዓይነት የዐውድ ፍንጭ ተጠቅሟል?',
     array['Definition', 'Example', 'Contrast', 'Cause and effect']::text[],
     array['Definition', 'Example', 'Contrast', 'Cause and effect']::text[],
     0, null, '[]'::jsonb, null,
     '"A franchise IS ..." explains the word directly: a definition clue.', '"A franchise IS ..." ቃሉን በቀጥታ ያብራራል፦ የትርጉም ፍንጭ።'),
    (v_quiz_id, 5, 'choice', false, '"Unlike his calm sister, Dawit is **hyperactive**; he cannot sit still for a minute." Hyperactive means ...', '"Unlike his calm sister, Dawit is **hyperactive**; he cannot sit still for a minute." Hyperactive means ...',
     array['very calm', 'always moving, too active', 'very sad', 'sleepy']::text[],
     array['very calm', 'always moving, too active', 'very sad', 'sleepy']::text[],
     1, null, '[]'::jsonb, null,
     '"Unlike his calm sister" (contrast) + "cannot sit still" → too active.', '"Unlike his calm sister" (ተቃራኒ) + "cannot sit still" → ከመጠን በላይ ንቁ።'),
    (v_quiz_id, 6, 'choice', false, '"**Celestial** bodies such as the sun, the moon and the stars have interested people for centuries." Celestial means ...', '"**Celestial** bodies such as the sun, the moon and the stars have interested people for centuries." Celestial means ...',
     array['of the earth''s rocks', 'of the sea', 'of the human body', 'of the sky']::text[],
     array['of the earth''s rocks', 'of the sea', 'of the human body', 'of the sky']::text[],
     3, null, '[]'::jsonb, null,
     'The examples (sun, moon, stars) are all in the sky: celestial = of the sky / heavens.', 'ምሳሌዎቹ (ፀሐይ፣ ጨረቃ፣ ከዋክብት) በሰማይ ናቸው፦ celestial = የሰማይ።'),
    (v_quiz_id, 7, 'choice', false, 'Which signal word usually introduces a CONTRAST clue?', 'ተቃራኒ ፍንጭን የሚያስተዋውቀው ቃል የትኛው ነው?',
     array['such as', 'that is', 'however', 'means']::text[],
     array['such as', 'that is', 'however', 'means']::text[],
     2, null, '[]'::jsonb, null,
     'However, but, unlike, whereas show contrast. Such as = example; that is = restatement; means = definition.', 'However፣ but፣ unlike ተቃራኒ ያሳያሉ።'),
    (v_quiz_id, 8, 'choice', false, '"The rain shows no sign of **letting up**." Let up means ...', '"The rain shows no sign of **letting up**." Let up means ...',
     array['start', 'go up', 'fall heavily', 'stop or become weaker']::text[],
     array['start', 'go up', 'fall heavily', 'stop or become weaker']::text[],
     3, null, '[]'::jsonb, null,
     'Let up = stop or become less strong. The rain is not stopping.', 'Let up = ማቆም ወይም መቀነስ።'),
    (v_quiz_id, 9, 'choice', false, '"I promised to meet him there, and I will not **let him down**." Let down means ...', '"I promised to meet him there, and I will not **let him down**." Let down means ...',
     array['call', 'help', 'visit', 'disappoint']::text[],
     array['call', 'help', 'visit', 'disappoint']::text[],
     3, null, '[]'::jsonb, null,
     'Not keeping a promise disappoints someone: let down = disappoint.', 'ቃልን አለመጠበቅ ሰውን ያሳዝናል፦ let down = ማሳዘን።'),
    (v_quiz_id, 10, 'choice', false, '"She never **let on** that she had a boyfriend." Let on means ...', '"She never **let on** that she had a boyfriend." Let on means ...',
     array['told others / revealed', 'forgot', 'refused', 'complained']::text[],
     array['told others / revealed', 'forgot', 'refused', 'complained']::text[],
     0, null, '[]'::jsonb, null,
     'Let on = reveal a secret or show that you know something.', 'Let on = ምስጢር መናገር።'),
    (v_quiz_id, 11, 'choice', false, '"Despite our expectation, the police officer **let him off** without arresting him." Let off means ...', '"Despite our expectation, the police officer **let him off** without arresting him." Let off means ...',
     array['punished him', 'followed him', 'did not punish him', 'let him into a car']::text[],
     array['punished him', 'followed him', 'did not punish him', 'let him into a car']::text[],
     2, null, '[]'::jsonb, null,
     '"without arresting him" → he was not punished.', '"without arresting him" → አልተቀጣም።'),
    (v_quiz_id, 12, 'choice', false, '"He opened the window to _____ the fresh air."', '"He opened the window to _____ the fresh air."',
     array['let on', 'let down', 'let off', 'let in']::text[],
     array['let on', 'let down', 'let off', 'let in']::text[],
     3, null, '[]'::jsonb, null,
     'Let in = allow to enter: the air comes in.', 'Let in = እንዲገባ መፍቀድ።'),
    (v_quiz_id, 13, 'choice', false, '"They look like they are in a hurry. Let''s move to the side and _____."', '"They look like they are in a hurry. Let''s move to the side and _____."',
     array['let them on', 'let them down', 'let them by', 'let them up']::text[],
     array['let them on', 'let them down', 'let them by', 'let them up']::text[],
     2, null, '[]'::jsonb, null,
     'Let by = allow someone to pass.', 'Let by = እንዲያልፉ መፍቀድ።'),
    (v_quiz_id, 14, 'choice', false, '"The students were _____ of the school early because of the heavy rain."', '"The students were _____ of the school early because of the heavy rain."',
     array['let on', 'let up', 'let out', 'let by']::text[],
     array['let on', 'let up', 'let out', 'let by']::text[],
     2, null, '[]'::jsonb, null,
     'Let out = allowed to leave.', 'Let out = እንዲወጡ ተፈቀደላቸው።'),
    (v_quiz_id, 15, 'choice', false, 'Choose the correct sentence.', 'ትክክለኛውን ዓረፍተ ነገር ምረጡ።',
     array['The judge let off him.', 'The judge let him of.', 'The judge let him off.', 'The judge off let him.']::text[],
     array['The judge let off him.', 'The judge let him of.', 'The judge let him off.', 'The judge off let him.']::text[],
     2, null, '[]'::jsonb, null,
     'With a pronoun, the pronoun goes between the verb and the particle: let him off.', 'ተውላጠ ስም በግሱና በparticle መሃል ይገባል፦ let him off።'),
    (v_quiz_id, 16, 'choice', false, '"I need to let down this dress; it is too short." Here "let down" means ...', '"I need to let down this dress; it is too short." Here "let down" means ...',
     array['disappoint', 'throw away', 'make longer', 'wash']::text[],
     array['disappoint', 'throw away', 'make longer', 'wash']::text[],
     2, null, '[]'::jsonb, null,
     'For clothes, let down = make longer (because it is too short).', 'ለልብስ let down = ማስረዘም።');
end
$migration$;
