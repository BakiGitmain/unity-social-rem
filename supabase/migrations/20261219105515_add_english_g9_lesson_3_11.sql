-- Lesson 3.11 Writing: Word Order, Paragraphs and Informal Letters
-- english / grade 9 / Unit Three
-- Generated from content/lessons/english/grade-9/unit-3/3-11.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '3.11') then
    raise exception 'Lesson 3.11 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '3.11', '3-11', 11, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '3-11', sort_order = 11, section_code = '3.11',
    section_title_en = 'Writing: Word Order, Paragraphs and Informal Letters', section_title_am = 'ጽሑፍ፦ የቃላት ቅደም ተከተል፣ አንቀጽና መደበኛ ያልሆነ ደብዳቤ',
    title_en = 'Writing: Word Order, Paragraphs and Informal Letters', title_am = 'ጽሑፍ፦ የቃላት ቅደም ተከተል፣ አንቀጽና መደበኛ ያልሆነ ደብዳቤ',
    summary_en = 'Rearrange jumbled words into correct sentences, build a paragraph (topic, supporting and concluding sentences) with linking words, and write an informal letter in the right format.', summary_am = 'የተዘበራረቁ ቃላትን ወደ ትክክለኛ ዓረፍተ ነገር ማስተካከል፣ አንቀጽ መገንባት (ርዕሰ፣ ደጋፊና መደምደሚያ ዓረፍተ ነገሮች) ከማያያዣ ቃላት ጋር፣ እና መደበኛ ያልሆነ ደብዳቤ በትክክለኛ ቅርጽ መጻፍ።',
    minutes = 11, main_topics = '[{"title":{"en":"Word order","am":"የቃላት ቅደም ተከተል"},"points":[{"en":"Subject + Verb + Object + Place + Time. Find the verb first.","am":"ባለቤት + ግስ + ተሳቢ + ቦታ + ጊዜ። መጀመሪያ ግሱን ፈልጉ።"},{"en":"Adjective before the noun; always/often/never before the main verb, after \"be\".","am":"ቅጽል ከስሙ በፊት፤ always/often/never ከዋናው ግስ በፊት፣ ከ\"be\" በኋላ።"}]},{"title":{"en":"Paragraph","am":"አንቀጽ"},"points":[{"en":"Topic sentence (main idea) → supporting sentences (reasons, facts, examples) → concluding sentence.","am":"ርዕሰ ዓረፍተ ነገር (ዋና ሐሳብ) → ደጋፊ ዓረፍተ ነገሮች → መደምደሚያ ዓረፍተ ነገር።"},{"en":"Unity = one main idea; coherence = logical order + linking words.","am":"አንድነት = አንድ ዋና ሐሳብ፤ ትስስር = ምክንያታዊ ቅደም ተከተል + ማያያዣ ቃላት።"},{"en":"Linking words: first, in addition, moreover, however, as a result, for example, in conclusion.","am":"ማያያዣ ቃላት፦ first፣ in addition፣ moreover፣ however፣ as a result፣ for example፣ in conclusion።"}]},{"title":{"en":"Informal letter","am":"መደበኛ ያልሆነ ደብዳቤ"},"points":[{"en":"Format: sender''s address → date → salutation → body (intro, main content, conclusion) → subscription → name.","am":"ቅርጽ፦ የላኪ አድራሻ → ቀን → ሰላምታ → ዋና ክፍል (መግቢያ፣ ይዘት፣ መደምደሚያ) → መዝጊያ → ስም።"},{"en":"Informal: Dear + first name, contractions, With love / Best wishes. Formal: Dear Sir/Madam, Yours faithfully.","am":"መደበኛ ያልሆነ፦ Dear + ስም፣ አጭር ቅርጾች፣ With love / Best wishes። መደበኛ፦ Dear Sir/Madam፣ Yours faithfully።"}]}]'::jsonb, glossary = '[{"term":{"en":"word order","am":"የቃላት ቅደም ተከተል"},"definition":{"en":"The fixed order of words in a sentence: subject + verb + object + place + time.","am":"በዓረፍተ ነገር ውስጥ ያለ ቋሚ የቃላት ቅደም ተከተል፦ ባለቤት + ግስ + ተሳቢ + ቦታ + ጊዜ።"}},{"term":{"en":"topic sentence","am":"ርዕሰ ዓረፍተ ነገር"},"definition":{"en":"The sentence (usually first) that gives the main idea of a paragraph.","am":"የአንቀጹን ዋና ሐሳብ የሚሰጥ ዓረፍተ ነገር (ብዙ ጊዜ የመጀመሪያው)።"}},{"term":{"en":"supporting sentences","am":"ደጋፊ ዓረፍተ ነገሮች"},"definition":{"en":"Sentences that explain the main idea with reasons, facts and examples.","am":"ዋናውን ሐሳብ በምክንያት፣ በእውነታና በምሳሌ የሚያብራሩ ዓረፍተ ነገሮች።"}},{"term":{"en":"concluding sentence","am":"መደምደሚያ ዓረፍተ ነገር"},"definition":{"en":"The last sentence, which restates the main idea.","am":"ዋናውን ሐሳብ የሚደግም የመጨረሻው ዓረፍተ ነገር።"}},{"term":{"en":"informal letter","am":"መደበኛ ያልሆነ ደብዳቤ"},"definition":{"en":"A friendly, personal letter to friends or family.","am":"ለጓደኛ ወይም ለቤተሰብ የሚጻፍ ወዳጃዊ፣ ግላዊ ደብዳቤ።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Rearranging words into sentences', 'ቃላትን ወደ ዓረፍተ ነገር ማስተካከል', 'layers',
     '[{"type":"paragraph","text":{"en":"English sentences follow a fixed **word order**: Subject + Verb + Object + (Place) + (Time). Find the verb first, then ask \"who/what does it?\" to find the subject.","am":"የእንግሊዝኛ ዓረፍተ ነገር ቋሚ **የቃላት ቅደም ተከተል (word order)** አለው፦ ባለቤት + ግስ + ተሳቢ + (ቦታ) + (ጊዜ)። መጀመሪያ ግሱን ፈልጉ፤ ከዚያ \"ማን/ምን ያደርገዋል?\" ብላችሁ ባለቤቱን አግኙ።"}},{"type":"table","headers":[{"en":"Subject","am":"Subject"},{"en":"Verb","am":"Verb"},{"en":"Object","am":"Object"},{"en":"Place","am":"Place"},{"en":"Time","am":"Time"}],"rows":[[{"en":"The students","am":"The students"},{"en":"write","am":"write"},{"en":"their homework","am":"their homework"},{"en":"in this room","am":"in this room"},{"en":"every day.","am":"every day."}],[{"en":"Technology","am":"Technology"},{"en":"has shown","am":"has shown"},{"en":"great improvements","am":"great improvements"},{"en":"–","am":"–"},{"en":"in the 21st century.","am":"in the 21st century."}]]},{"type":"example","title":{"en":"Module examples","am":"የሞጁል ምሳሌዎች"},"text":{"en":"economic, the, of, major, development, governments, is, focus → **Economic development is the major focus of governments.**\ngreat, in, 21st, has, the, shown, improvements, technology, century → **Technology has shown great improvements in the 21st century.**\nof, people, awareness, growing, have, some, started, measures, as a result, taking → **As a result of growing awareness, some people have started taking measures.**","am":"economic, the, of, major, development, governments, is, focus → **Economic development is the major focus of governments.** (የኢኮኖሚ ልማት የመንግሥታት ዋና ትኩረት ነው።)\ngreat, in, 21st, has, the, shown, improvements, technology, century → **Technology has shown great improvements in the 21st century.**\nof, people, awareness, growing, have, some, started, measures, as a result, taking → **As a result of growing awareness, some people have started taking measures.**"}},{"type":"tip","title":{"en":"Adjectives and adverbs","am":"ቅጽሎችና ተውሳኮች"},"text":{"en":"Adjectives go **before** the noun (major focus, great improvements). Frequency adverbs (always, often, never) go before the main verb but after \"be\": \"She **always** comes on time.\" / \"He is **always** late.\"","am":"ቅጽሎች ከስሙ **በፊት** ይመጣሉ (major focus፣ great improvements)። የድግግሞሽ ተውሳኮች (always፣ often፣ never) ከዋናው ግስ በፊት ግን ከ\"be\" በኋላ፦ \"She **always** comes on time.\" / \"He is **always** late.\""}}]'::jsonb),
    (v_lesson_id, 2, 'The parts of a paragraph', 'የአንቀጽ ክፍሎች', 'file-text',
     '[{"type":"points","items":[{"icon":"target","title":{"en":"Topic sentence","am":"ርዕሰ ዓረፍተ ነገር"},"text":{"en":"Usually the FIRST sentence. It gives the main idea of the whole paragraph.","am":"ብዙ ጊዜ የመጀመሪያው ዓረፍተ ነገር ነው። የአንቀጹን ዋና ሐሳብ ይሰጣል።"}},{"icon":"list-checks","title":{"en":"Supporting sentences","am":"ደጋፊ ዓረፍተ ነገሮች"},"text":{"en":"Explain the main idea with reasons, facts and examples.","am":"ዋናውን ሐሳብ በምክንያት፣ በእውነታና በምሳሌ ያብራራሉ።"}},{"icon":"pen-line","title":{"en":"Concluding sentence","am":"መደምደሚያ ዓረፍተ ነገር"},"text":{"en":"The LAST sentence. It restates the main idea or gives a final thought.","am":"የመጨረሻው ዓረፍተ ነገር። ዋናውን ሐሳብ በሌላ አባባል ይደግማል ወይም የመጨረሻ ሐሳብ ይሰጣል።"}}]},{"type":"keypoint","variant":"important","title":{"en":"Unity and coherence","am":"አንድነትና ትስስር"},"text":{"en":"**Unity:** every sentence is about the one main idea (no off-topic sentences). **Coherence:** the ideas follow a logical order and are joined by linking words.","am":"**አንድነት (unity)፦** ሁሉም ዓረፍተ ነገሮች ስለ አንዱ ዋና ሐሳብ ናቸው (ከርዕሱ የወጣ ዓረፍተ ነገር የለም)። **ትስስር (coherence)፦** ሐሳቦቹ በምክንያታዊ ቅደም ተከተል ይሄዳሉ፣ በማያያዣ ቃላትም ይገናኛሉ።"}}]'::jsonb),
    (v_lesson_id, 3, 'A model paragraph with linking words', 'ምሳሌ አንቀጽ ከማያያዣ ቃላት ጋር', 'pen-line',
     '[{"type":"example","title":{"en":"Causes and solutions of car accidents in Ethiopia","am":"በኢትዮጵያ የመኪና አደጋ መንስኤዎችና መፍትሔዎች"},"text":{"en":"**(Topic)** Car accidents in Ethiopia have several causes, but they can be reduced. **First,** many drivers break traffic rules by speeding or driving after drinking. **In addition,** some vehicles are overloaded, and many roads are in poor condition. **However,** these problems have solutions. The government should enforce the law and maintain the roads. **Moreover,** awareness creation can teach both drivers and pedestrians to be careful. **(Concluding)** **In conclusion,** if everyone respects the rules, many lives will be saved.","am":"**(Topic)** Car accidents in Ethiopia have several causes, but they can be reduced. **First,** many drivers break traffic rules by speeding or driving after drinking. **In addition,** some vehicles are overloaded, and many roads are in poor condition. **However,** these problems have solutions. The government should enforce the law and maintain the roads. **Moreover,** awareness creation can teach both drivers and pedestrians to be careful. **(Concluding)** **In conclusion,** if everyone respects the rules, many lives will be saved.\n\n(ርዕሰ ዓረፍተ ነገሩ ዋና ሐሳቡን ይሰጣል፤ ደጋፊዎቹ መንስኤና መፍትሔ ያብራራሉ፤ መደምደሚያው ሐሳቡን ይዘጋል።)"}},{"type":"table","headers":[{"en":"Purpose","am":"ዓላማ"},{"en":"Linking words","am":"ማያያዣ ቃላት"}],"rows":[[{"en":"Order","am":"ቅደም ተከተል"},{"en":"first, second, then, finally","am":"first, second, then, finally"}],[{"en":"Adding","am":"መጨመር"},{"en":"in addition, moreover, furthermore, also","am":"in addition, moreover, furthermore, also"}],[{"en":"Contrast","am":"ተቃርኖ"},{"en":"however, but, although, on the other hand","am":"however, but, although, on the other hand"}],[{"en":"Result","am":"ውጤት"},{"en":"so, therefore, as a result, thus","am":"so, therefore, as a result, thus"}],[{"en":"Example","am":"ምሳሌ"},{"en":"for example, for instance, such as","am":"for example, for instance, such as"}],[{"en":"Conclusion","am":"መደምደሚያ"},{"en":"in conclusion, to sum up, in short","am":"in conclusion, to sum up, in short"}]]}]'::jsonb),
    (v_lesson_id, 4, 'Informal letter: the format', 'መደበኛ ያልሆነ ደብዳቤ፦ ቅርጹ', 'scroll-text',
     '[{"type":"paragraph","text":{"en":"An **informal letter** is written to people close to you: friends, family and relatives. The tone is friendly and personal, but it still follows a general pattern.","am":"**መደበኛ ያልሆነ ደብዳቤ (informal letter)** ለቅርብ ሰዎች ይጻፋል፦ ለጓደኞች፣ ለቤተሰብና ለዘመዶች። ቃናው ወዳጃዊና ግላዊ ነው፤ ግን አሁንም አጠቃላይ ቅርጽ ይከተላል።"}},{"type":"list","ordered":true,"items":[{"en":"**Sender''s address** (top right)","am":"**የላኪው አድራሻ** (ከላይ በቀኝ)"},{"en":"**Date** (e.g. 25 April 2020), under the address","am":"**ቀን** (ለምሳሌ 25 April 2020)፣ ከአድራሻው በታች"},{"en":"**Salutation** (Dear Mom, / Dear Abebe,)","am":"**ሰላምታ** (Dear Mom, / Dear Abebe,)"},{"en":"**Body**: introduction (greeting, reason for writing) → main content → conclusion","am":"**ዋና ክፍል**፦ መግቢያ (ሰላምታ፣ የመጻፍ ምክንያት) → ዋና ይዘት → መደምደሚያ"},{"en":"**Subscription** (closing): Yours, / With love, / Best wishes,","am":"**መዝጊያ**፦ Yours, / With love, / Best wishes,"},{"en":"**Writer''s name** (first name only)","am":"**የጸሐፊው ስም** (የመጀመሪያ ስም ብቻ)"}]},{"type":"table","headers":[{"en":"Feature","am":"ባሕርይ"},{"en":"Informal letter","am":"መደበኛ ያልሆነ"},{"en":"Formal letter","am":"መደበኛ"}],"rows":[[{"en":"Reader","am":"አንባቢ"},{"en":"friends, family","am":"ጓደኛ፣ ቤተሰብ"},{"en":"officials, companies","am":"ባለሥልጣናት፣ ድርጅቶች"}],[{"en":"Salutation","am":"ሰላምታ"},{"en":"Dear Kidist,","am":"Dear Kidist,"},{"en":"Dear Sir/Madam,","am":"Dear Sir/Madam,"}],[{"en":"Language","am":"ቋንቋ"},{"en":"contractions, friendly (I''m, don''t)","am":"አጭር ቅርጾች፣ ወዳጃዊ"},{"en":"full forms, polite (I am, do not)","am":"ሙሉ ቅርጾች፣ ጨዋ"}],[{"en":"Closing","am":"መዝጊያ"},{"en":"With love, / Best wishes,","am":"With love, / Best wishes,"},{"en":"Yours faithfully, / Yours sincerely,","am":"Yours faithfully, / Yours sincerely,"}]]}]'::jsonb),
    (v_lesson_id, 5, 'A model informal letter', 'ምሳሌ መደበኛ ያልሆነ ደብዳቤ', 'pen-line',
     '[{"type":"example","title":{"en":"A letter to a friend after a car accident","am":"ከመኪና አደጋ በኋላ ለጓደኛ የተጻፈ ደብዳቤ"},"text":{"en":"P.O. Box 120, Adama\n12 March 2025\n\nDear Dawit,\n\nI was very sorry to hear about your car accident last week. I hope you are feeling better now.\n\nMy mother told me that the doctors say you will recover soon. Please rest and follow their advice. We all miss you at school, and I will bring you the notes from our English and Maths lessons.\n\nGet well soon, my friend. I will visit you on Saturday.\n\nWith best wishes,\nKalkidan","am":"P.O. Box 120, Adama\n12 March 2025\n\nDear Dawit,\n\nI was very sorry to hear about your car accident last week. I hope you are feeling better now.\n\nMy mother told me that the doctors say you will recover soon. Please rest and follow their advice. We all miss you at school, and I will bring you the notes from our English and Maths lessons.\n\nGet well soon, my friend. I will visit you on Saturday.\n\nWith best wishes,\nKalkidan\n\n(ክፍሎቹ፦ አድራሻ፣ ቀን፣ ሰላምታ፣ መግቢያ፣ ዋና ይዘት፣ መደምደሚያ፣ መዝጊያ፣ ስም። ቃናው የሚያጽናና ነው።)"}},{"type":"tip","title":{"en":"Consoling tone","am":"የማጽናኛ ቃና"},"text":{"en":"Useful phrases: \"I was so sorry to hear about...\", \"I hope you get well soon.\", \"My thoughts are with you.\", \"Please accept my deepest sympathy.\" (for someone who lost a family member)","am":"ጠቃሚ አገላለጾች፦ \"I was so sorry to hear about...\"፣ \"I hope you get well soon.\"፣ \"My thoughts are with you.\"፣ \"Please accept my deepest sympathy.\" (የቤተሰብ አባል ላጣ ሰው)"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Writing: Word Order, Paragraphs and Informal Letters', 'ፈተና፦ ጽሑፍ፦ የቃላት ቅደም ተከተል፣ አንቀጽና መደበኛ ያልሆነ ደብዳቤ', 'National-exam style: choose the best answer (A–D).', 'የብሔራዊ ፈተና ዓይነት፦ ትክክለኛውን መልስ (A–D) ምረጡ።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Rearrange: "economic / the / of / major / development / governments / is / focus"', 'ቃላቱን አስተካክሉ',
     array['The major focus is economic of governments development.', 'The focus of economic is development major governments.', 'Governments is the major focus of economic development.', 'Economic development is the major focus of governments.']::text[],
     array['The major focus is economic of governments development.', 'The focus of economic is development major governments.', 'Governments is the major focus of economic development.', 'Economic development is the major focus of governments.']::text[],
     3, null, '[]'::jsonb, null,
     'Subject (Economic development) + verb (is) + complement (the major focus of governments).', 'ባለቤት (Economic development) + ግስ (is) + ማሟያ (the major focus of governments)።'),
    (v_quiz_id, 2, 'choice', false, 'Rearrange: "great / in / 21st / has / the / shown / improvements / technology / century"', 'ቃላቱን አስተካክሉ',
     array['Technology has shown great improvements in the 21st century.', 'The 21st century has shown technology great improvements in.', 'Great technology has shown in the 21st century improvements.', 'Technology in the 21st has shown century great improvements.']::text[],
     array['Technology has shown great improvements in the 21st century.', 'The 21st century has shown technology great improvements in.', 'Great technology has shown in the 21st century improvements.', 'Technology in the 21st has shown century great improvements.']::text[],
     0, null, '[]'::jsonb, null,
     'S (Technology) + V (has shown) + O (great improvements) + Time (in the 21st century).', 'ባ (Technology) + ግ (has shown) + ተ (great improvements) + ጊዜ (in the 21st century)።'),
    (v_quiz_id, 3, 'choice', false, 'Choose the sentence with correct word order.', 'ትክክለኛ የቃላት ቅደም ተከተል ያለውን ምረጡ።',
     array['She comes always on time.', 'Always she on time comes.', 'She always comes on time.', 'She on time always comes.']::text[],
     array['She comes always on time.', 'Always she on time comes.', 'She always comes on time.', 'She on time always comes.']::text[],
     2, null, '[]'::jsonb, null,
     'Frequency adverbs go before the main verb: always comes.', 'የድግግሞሽ ተውሳክ ከዋናው ግስ በፊት፦ always comes።'),
    (v_quiz_id, 4, 'choice', false, 'Choose the correct order.', 'ትክክለኛውን ቅደም ተከተል ምረጡ።',
     array['We visited Lalibela last year.', 'We visited last year Lalibela.', 'Last year visited we Lalibela.', 'We last year Lalibela visited.']::text[],
     array['We visited Lalibela last year.', 'We visited last year Lalibela.', 'Last year visited we Lalibela.', 'We last year Lalibela visited.']::text[],
     0, null, '[]'::jsonb, null,
     'Object (Lalibela) before time (last year).', 'ተሳቢ (Lalibela) ከጊዜ (last year) በፊት።'),
    (v_quiz_id, 5, 'choice', false, 'Which sentence gives the MAIN IDEA of a paragraph?', 'የአንቀጹን ዋና ሐሳብ የሚሰጠው የትኛው ዓረፍተ ነገር ነው?',
     array['The supporting sentence', 'The example sentence', 'The topic sentence', 'The last word']::text[],
     array['The supporting sentence', 'The example sentence', 'The topic sentence', 'The last word']::text[],
     2, null, '[]'::jsonb, null,
     'The topic sentence states the main idea.', 'ርዕሰ ዓረፍተ ነገሩ ዋና ሐሳቡን ይገልጻል።'),
    (v_quiz_id, 6, 'choice', false, 'Which is the best TOPIC sentence for a paragraph about the effects of road accidents on families?', 'ስለ መንገድ አደጋ በቤተሰብ ላይ ስላለው ተጽዕኖ አንቀጽ ምርጡ ርዕሰ ዓረፍተ ነገር የትኛው ነው?',
     array['My uncle has a blue car.', 'In conclusion, we must be careful.', 'Hospitals are open at night.', 'Road accidents cause serious problems for families.']::text[],
     array['My uncle has a blue car.', 'In conclusion, we must be careful.', 'Hospitals are open at night.', 'Road accidents cause serious problems for families.']::text[],
     3, null, '[]'::jsonb, null,
     'It is general and covers the whole paragraph. The others are details or a conclusion.', 'አጠቃላይ ነው፤ አንቀጹን በሙሉ ይሸፍናል። ሌሎቹ ዝርዝር ወይም መደምደሚያ ናቸው።'),
    (v_quiz_id, 7, 'choice', false, '"Many drivers break the rules. _____, some vehicles are overloaded." (adding an idea)', '"Many drivers break the rules. _____, some vehicles are overloaded." (adding an idea)',
     array['However', 'In addition', 'In conclusion', 'For example']::text[],
     array['However', 'In addition', 'In conclusion', 'For example']::text[],
     1, null, '[]'::jsonb, null,
     'We are adding another cause → In addition.', 'ሌላ መንስኤ እየጨመርን ነው → In addition።'),
    (v_quiz_id, 8, 'choice', false, '"The roads are dangerous. _____, the government plans to repair them." (contrast with hope)', '"The roads are dangerous. _____, the government plans to repair them." (contrast with hope)',
     array['Moreover', 'For instance', 'However', 'First']::text[],
     array['Moreover', 'For instance', 'However', 'First']::text[],
     2, null, '[]'::jsonb, null,
     'It shows a contrast (problem → solution): however.', 'ተቃርኖ ያሳያል (ችግር → መፍትሔ)፦ however።'),
    (v_quiz_id, 9, 'choice', false, '"He drove too fast. _____, he had an accident."', '"He drove too fast. _____, he had an accident."',
     array['Although', 'For example', 'As a result', 'On the other hand']::text[],
     array['Although', 'For example', 'As a result', 'On the other hand']::text[],
     2, null, '[]'::jsonb, null,
     'Cause → result: as a result.', 'ምክንያት → ውጤት፦ as a result።'),
    (v_quiz_id, 10, 'choice', false, 'A sentence that does not talk about the main idea breaks the paragraph''s ...', 'ስለ ዋናው ሐሳብ የማይናገር ዓረፍተ ነገር የአንቀጹን ... ይጥሳል።',
     array['date', 'salutation', 'unity', 'spelling']::text[],
     array['date', 'salutation', 'unity', 'spelling']::text[],
     2, null, '[]'::jsonb, null,
     'Unity = every sentence supports one main idea.', 'አንድነት = ሁሉም ዓረፍተ ነገሮች አንድ ዋና ሐሳብ ይደግፋሉ።'),
    (v_quiz_id, 11, 'choice', false, 'In an informal letter, what comes right after the sender''s address?', 'በመደበኛ ያልሆነ ደብዳቤ ከላኪው አድራሻ ቀጥሎ ምን ይመጣል?',
     array['The salutation', 'The date', 'The body', 'The writer''s name']::text[],
     array['The salutation', 'The date', 'The body', 'The writer''s name']::text[],
     1, null, '[]'::jsonb, null,
     'Format: address → date → salutation → body → subscription → name.', 'ቅርጽ፦ አድራሻ → ቀን → ሰላምታ → ዋና ክፍል → መዝጊያ → ስም።'),
    (v_quiz_id, 12, 'choice', false, '"Dear Mom," is the ... of a letter.', '"Dear Mom," is the ... of a letter.',
     array['subscription', 'address', 'conclusion', 'salutation']::text[],
     array['subscription', 'address', 'conclusion', 'salutation']::text[],
     3, null, '[]'::jsonb, null,
     'The greeting at the start is the salutation.', 'በመጀመሪያ ያለው ሰላምታ salutation ነው።'),
    (v_quiz_id, 13, 'choice', false, 'Which closing (subscription) is best for an informal letter to a friend?', 'ለጓደኛ ለሚጻፍ ደብዳቤ ምርጡ መዝጊያ የትኛው ነው?',
     array['Yours faithfully,', 'To whom it may concern,', 'Dear Sir,', 'With best wishes,']::text[],
     array['Yours faithfully,', 'To whom it may concern,', 'Dear Sir,', 'With best wishes,']::text[],
     3, null, '[]'::jsonb, null,
     '"With best wishes" is friendly. "Yours faithfully" is formal.', '"With best wishes" ወዳጃዊ ነው። "Yours faithfully" መደበኛ ነው።'),
    (v_quiz_id, 14, 'choice', false, 'Who do we write informal letters to?', 'መደበኛ ያልሆነ ደብዳቤ ለማን እንጽፋለን?',
     array['A bank manager', 'A government office', 'A newspaper editor about a complaint', 'A close friend or relative']::text[],
     array['A bank manager', 'A government office', 'A newspaper editor about a complaint', 'A close friend or relative']::text[],
     3, null, '[]'::jsonb, null,
     'Informal letters go to close acquaintances: friends, family, relatives.', 'መደበኛ ያልሆነ ደብዳቤ ለቅርብ ሰዎች ይጻፋል።'),
    (v_quiz_id, 15, 'choice', false, 'Which sentence is best for a letter to a friend who lost his father?', 'አባቱን ላጣ ጓደኛ ለሚጻፍ ደብዳቤ ምርጡ ዓረፍተ ነገር የትኛው ነው?',
     array['Please accept my deepest sympathy.', 'Congratulations on your success!', 'I am writing to complain about the service.', 'See you at the party!']::text[],
     array['Please accept my deepest sympathy.', 'Congratulations on your success!', 'I am writing to complain about the service.', 'See you at the party!']::text[],
     0, null, '[]'::jsonb, null,
     'A consoling tone is needed: "Please accept my deepest sympathy."', 'የማጽናኛ ቃና ያስፈልጋል፦ "Please accept my deepest sympathy."');
end
$migration$;
