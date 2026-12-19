-- Lesson 4.3 Vocabulary: Collocations and Phrasal Verbs
-- english / grade 9 / Unit Four
-- Generated from content/lessons/english/grade-9/unit-4/4-3.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '4.3') then
    raise exception 'Lesson 4.3 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '4.3', '4-3', 3, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '4-3', sort_order = 3, section_code = '4.3',
    section_title_en = 'Vocabulary: Collocations and Phrasal Verbs', section_title_am = 'ቃላት፦ ተጓዳኝ ቃላትና ሐረጋዊ ግሶች',
    title_en = 'Vocabulary: Collocations and Phrasal Verbs', title_am = 'ቃላት፦ ተጓዳኝ ቃላትና ሐረጋዊ ግሶች',
    summary_en = 'Learn word partners (big mistake, heavy rain, rich culture, strong wind, make a decision, do homework) and the phrasal verbs name after, take after, bring up, carry on, call up, plus other common exam phrasal verbs.', summary_am = 'የቃላት ጥምረቶችን (big mistake፣ heavy rain፣ rich culture፣ strong wind፣ make a decision፣ do homework) እና name after፣ take after፣ bring up፣ carry on፣ call up ሐረጋዊ ግሶችን፣ እንዲሁም ሌሎች የተለመዱ የፈተና ሐረጋዊ ግሶችን መማር።',
    minutes = 11, main_topics = '[{"title":{"en":"Collocations","am":"ተጓዳኝ ቃላት"},"points":[{"en":"big + disappointment/failure/mistake/surprise; heavy + bag/rain/snow/traffic.","am":"big + disappointment/failure/mistake/surprise፤ heavy + bag/rain/snow/traffic።"},{"en":"rich + culture/history/people/vocabulary; strong + accent/drink/smell/taste/wind/stand.","am":"rich + culture/history/people/vocabulary፤ strong + accent/drink/smell/taste/wind/stand።"},{"en":"make = create (a mistake, a decision, money); do = tasks (homework, business, your best).","am":"make = መፍጠር (a mistake፣ a decision፣ money)፤ do = ተግባራት (homework፣ business፣ your best)።"},{"en":"depend on, interested in, good at, afraid of, responsible for.","am":"depend on፣ interested in፣ good at፣ afraid of፣ responsible for።"}]},{"title":{"en":"Phrasal verbs","am":"ሐረጋዊ ግሶች"},"points":[{"en":"name after = give the same name; take after = resemble; bring up = raise; carry on = continue; call up = phone.","am":"name after = በስም መሰየም፤ take after = መምሰል፤ bring up = ማሳደግ፤ carry on = መቀጠል፤ call up = መደወል።"},{"en":"look after = care for; give up = stop; put off = postpone; turn down = refuse; find out = discover; run out of = have none left.","am":"look after = መንከባከብ፤ give up = መተው፤ put off = ማስተላለፍ፤ turn down = አለመቀበል፤ find out = ማወቅ፤ run out of = ማለቅ።"}]}]'::jsonb, glossary = '[{"term":{"en":"collocation","am":"ተጓዳኝ ቃላት"},"definition":{"en":"Words that usually go together (heavy rain, make a mistake).","am":"ብዙ ጊዜ አብረው የሚሄዱ ቃላት (heavy rain፣ make a mistake)።"}},{"term":{"en":"take after","am":"መምሰል"},"definition":{"en":"To look or behave like an older family member.","am":"የቤተሰብ አባልን በመልክ ወይም በጠባይ መምሰል።"}},{"term":{"en":"bring up","am":"ማሳደግ"},"definition":{"en":"To raise and care for a child.","am":"ልጅን ማሳደግና መንከባከብ።"}},{"term":{"en":"carry on","am":"መቀጠል"},"definition":{"en":"To continue doing something.","am":"አንድን ነገር ማድረግ መቀጠል።"}}]'::jsonb,
    homework = '[{"id":"hw1","type":"choice","question":{"en":"Complete with the right collocation: \"It will be a ______ failure for you if you do not accept my advice.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"It will be a ______ failure for you if you do not accept my advice.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":0,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"big failure.","am":"big failure።"}}],"answer":{"en":"big","am":"big"}}},{"id":"hw2","type":"choice","question":{"en":"Complete with the right collocation: \"We expect ______ rain in the coming two months.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"We expect ______ rain in the coming two months.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":1,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"heavy rain.","am":"heavy rain።"}}],"answer":{"en":"heavy","am":"heavy"}}},{"id":"hw3","type":"choice","question":{"en":"Complete with the right collocation: \"Several people have been displaced because of ______ wind destruction.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"Several people have been displaced because of ______ wind destruction.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":3,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"strong wind.","am":"strong wind።"}}],"answer":{"en":"strong","am":"strong"}}},{"id":"hw4","type":"choice","question":{"en":"Complete with the right collocation: \"Even though we have ______ culture, we do not use it for our socio-economic development.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"Even though we have ______ culture, we do not use it for our socio-economic development.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":2,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"rich culture.","am":"rich culture።"}}],"answer":{"en":"rich","am":"rich"}}},{"id":"hw5","type":"choice","question":{"en":"Complete with the right collocation: \"Every student must avoid having ______ drink while coming to class.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"Every student must avoid having ______ drink while coming to class.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":3,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"strong drink (alcohol).","am":"strong drink (አልኮል)።"}}],"answer":{"en":"strong","am":"strong"}}},{"id":"hw6","type":"choice","question":{"en":"Complete with the right collocation: \"Our ______ history usually surprises people from abroad.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"Our ______ history usually surprises people from abroad.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":2,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"rich history.","am":"rich history።"}}],"answer":{"en":"rich","am":"rich"}}},{"id":"hw7","type":"choice","question":{"en":"Complete with the right collocation: \"We need to have a ______ stand for our country''s sovereignty.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"We need to have a ______ stand for our country''s sovereignty.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":3,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"a strong stand = a firm opinion.","am":"a strong stand = ጠንካራ አቋም።"}}],"answer":{"en":"strong","am":"strong"}}},{"id":"hw8","type":"choice","question":{"en":"Complete with the right collocation: \"An accident caused ______ traffic on the highway.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"An accident caused ______ traffic on the highway.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":1,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"heavy traffic.","am":"heavy traffic።"}}],"answer":{"en":"heavy","am":"heavy"}}},{"id":"hw9","type":"choice","question":{"en":"Complete with the right collocation: \"You can see they''re very ______ people by what they wear.\"","am":"ትክክለኛውን ተጓዳኝ ቃል ሙሉ፦ \"You can see they''re very ______ people by what they wear.\""},"tip":{"en":"Which adjective naturally goes with the noun after the blank?","am":"ከክፍት ቦታው በኋላ ካለው ስም ጋር በተፈጥሮ የሚሄደው ቅጽል የትኛው ነው?"},"hints":[],"answers":[{"label":{"en":"Choose the answer","am":"መልሱን ምረጡ"},"spec":{"kind":"choice","correct":2,"options":[{"en":"big","am":"big"},{"en":"heavy","am":"heavy"},{"en":"rich","am":"rich"},{"en":"strong","am":"strong"}]}}],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"rich people.","am":"rich people።"}}],"answer":{"en":"rich","am":"rich"}}}]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'What is a collocation?', 'ተጓዳኝ ቃል ምንድን ነው?', 'layers',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Collocation","am":"ተጓዳኝ ቃላት (Collocation)"},"text":{"en":"A **collocation** is a pair or group of words that usually go together. We say **heavy rain** (not \"strong rain\") and **strong wind** (not \"heavy wind\"). There is no rule: you learn them by reading and listening.","am":"**ተጓዳኝ ቃላት (collocation)** ብዙ ጊዜ አብረው የሚሄዱ ጥንድ ወይም የቃላት ቡድን ናቸው። **heavy rain** እንላለን (\"strong rain\" አይደለም)፣ **strong wind** እንላለን (\"heavy wind\" አይደለም)። ሕግ የለውም፤ በማንበብና በማዳመጥ ይማራሉ።"}},{"type":"table","headers":[{"en":"Adjective","am":"ቅጽል"},{"en":"Nouns it goes with","am":"አብሮት የሚሄዱ ስሞች"}],"rows":[[{"en":"big","am":"big"},{"en":"disappointment, failure, mistake, surprise","am":"disappointment, failure, mistake, surprise"}],[{"en":"heavy","am":"heavy"},{"en":"bag, box, rain, snow, suitcase, traffic","am":"bag, box, rain, snow, suitcase, traffic"}],[{"en":"rich","am":"rich"},{"en":"culture, history, people, vocabulary","am":"culture, history, people, vocabulary"}],[{"en":"strong","am":"strong"},{"en":"accent, drink, smell, taste, wind, stand (opinion)","am":"accent, drink, smell, taste, wind, stand (opinion)"}]]}]'::jsonb),
    (v_lesson_id, 2, 'Verb collocations: make, do, take, have', 'የግስ ጥምረቶች፦ make፣ do፣ take፣ have', 'list-checks',
     '[{"type":"table","headers":[{"en":"Verb","am":"ግስ"},{"en":"Common partners","am":"የተለመዱ ጥምረቶች"}],"rows":[[{"en":"make","am":"make"},{"en":"a mistake, a decision, a noise, money, progress, an effort, a plan, friends","am":"a mistake, a decision, a noise, money, progress, an effort, a plan, friends"}],[{"en":"do","am":"do"},{"en":"homework, housework, business, your best, exercise, a favour, research","am":"homework, housework, business, your best, exercise, a favour, research"}],[{"en":"take","am":"take"},{"en":"a photo, a break, an exam, a bus/taxi, care of, part in","am":"a photo, a break, an exam, a bus/taxi, care of, part in"}],[{"en":"have","am":"have"},{"en":"breakfast, a party, a rest, fun, a good time","am":"breakfast, a party, a rest, fun, a good time"}]]},{"type":"tip","title":{"en":"make or do?","am":"make ወይስ do?"},"text":{"en":"**make** = create or produce something new (make a cake, make a plan). **do** = activities, work and tasks (do the dishes, do homework). Remember: \"I **made** a mistake when I **did** my homework.\"","am":"**make** = አዲስ ነገር መፍጠር ወይም ማምረት (make a cake፣ make a plan)። **do** = ተግባራት፣ ሥራና ኃላፊነቶች (do the dishes፣ do homework)። አስታውሱ፦ \"I **made** a mistake when I **did** my homework.\""}},{"type":"keypoint","variant":"note","title":{"en":"Verb + preposition","am":"ግስ + መስተዋድድ"},"text":{"en":"These are collocations too: depend **on**, interested **in**, good **at**, afraid **of**, responsible **for**, listen **to**, agree **with** someone.","am":"እነዚህም ጥምረቶች ናቸው፦ depend **on**፣ interested **in**፣ good **at**፣ afraid **of**፣ responsible **for**፣ listen **to**፣ agree **with** someone።"}}]'::jsonb),
    (v_lesson_id, 3, 'Phrasal verbs from the module letter', 'ከሞጁሉ ደብዳቤ የተገኙ ሐረጋዊ ግሶች', 'scroll-text',
     '[{"type":"example","title":{"en":"Dear Tigist (module letter)","am":"ውድ ትግስት (የሞጁሉ ደብዳቤ)"},"text":{"en":"\"...My sister decided to **name** her child **after** his grandfather. In fact her child **takes after** his father. She also finds it hard to imagine **bringing up** her first child. However, with my mother''s help she **carried on** to bring her child up. ... I will **call** you **up** as soon as I can.\"","am":"\"...My sister decided to **name** her child **after** his grandfather. In fact her child **takes after** his father. She also finds it hard to imagine **bringing up** her first child. However, with my mother''s help she **carried on** to bring her child up. ... I will **call** you **up** as soon as I can.\"\n(እህቴ ልጇን በአያቱ ስም ሰየመች፤ ልጁ አባቱን ይመስላል፤ ልጅ ማሳደግ ከባድ መስሎአት ነበር፤ በእናቴ እርዳታ ቀጠለች፤ በቅርቡ እደውልልሻለሁ።)"}},{"type":"table","headers":[{"en":"Phrasal verb","am":"ሐረጋዊ ግስ"},{"en":"Meaning","am":"ትርጉም"}],"rows":[[{"en":"name (someone) after","am":"name (someone) after"},{"en":"give a child the same name as another person","am":"በሌላ ሰው ስም መሰየም"}],[{"en":"take after","am":"take after"},{"en":"look or behave like an older family member","am":"የቤተሰብ አባልን መምሰል"}],[{"en":"bring up","am":"bring up"},{"en":"raise and care for a child","am":"ልጅ ማሳደግ"}],[{"en":"carry on","am":"carry on"},{"en":"continue","am":"መቀጠል"}],[{"en":"call (someone) up","am":"call (someone) up"},{"en":"telephone someone","am":"ስልክ መደወል"}]]}]'::jsonb),
    (v_lesson_id, 4, 'More phrasal verbs for the exam', 'ለፈተና ተጨማሪ ሐረጋዊ ግሶች', 'git-branch',
     '[{"type":"table","headers":[{"en":"Phrasal verb","am":"ሐረጋዊ ግስ"},{"en":"Meaning","am":"ትርጉም"},{"en":"Example","am":"ምሳሌ"}],"rows":[[{"en":"look after","am":"look after"},{"en":"take care of","am":"መንከባከብ"},{"en":"She looks after her little brother.","am":"She looks after her little brother."}],[{"en":"look for","am":"look for"},{"en":"try to find","am":"መፈለግ"},{"en":"I''m looking for my keys.","am":"I''m looking for my keys."}],[{"en":"give up","am":"give up"},{"en":"stop trying / stop a habit","am":"መተው"},{"en":"Don''t give up; you can pass!","am":"Don''t give up; you can pass!"}],[{"en":"put off","am":"put off"},{"en":"postpone, delay","am":"ማስተላለፍ"},{"en":"They put off the meeting until Monday.","am":"They put off the meeting until Monday."}],[{"en":"turn down","am":"turn down"},{"en":"refuse; make quieter","am":"አለመቀበል፤ ድምፅ መቀነስ"},{"en":"He turned down the job offer.","am":"He turned down the job offer."}],[{"en":"find out","am":"find out"},{"en":"discover information","am":"ማወቅ፣ ማግኘት"},{"en":"I found out the truth.","am":"I found out the truth."}],[{"en":"run out of","am":"run out of"},{"en":"have no more left","am":"ማለቅ"},{"en":"We ran out of fuel on the road.","am":"We ran out of fuel on the road."}],[{"en":"get along (with)","am":"get along (with)"},{"en":"have a good relationship","am":"መግባባት"},{"en":"I get along well with my classmates.","am":"I get along well with my classmates."}]]},{"type":"tip","title":{"en":"Exam trick","am":"የፈተና ዘዴ"},"text":{"en":"Replace the phrasal verb with each option''s one-word meaning. The sentence that still makes sense is your answer: \"She **takes after** her mother\" → \"She **resembles** her mother\" ✓.","am":"ሐረጋዊ ግሱን በእያንዳንዱ አማራጭ ትርጉም ተኩ። ትርጉም የሚሰጠው መልሱ ነው፦ \"She **takes after** her mother\" → \"She **resembles** her mother\" ✓።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Vocabulary: Collocations and Phrasal Verbs', 'ፈተና፦ ቃላት፦ ተጓዳኝ ቃላትና ሐረጋዊ ግሶች', 'National-exam style: choose the best answer (A–D).', 'የብሔራዊ ፈተና ዓይነት፦ ትክክለኛውን መልስ (A–D) ምረጡ።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which is a correct collocation?', 'ትክክለኛው ጥምረት የትኛው ነው?',
     array['strong rain', 'rich rain', 'big rain', 'heavy rain']::text[],
     array['strong rain', 'rich rain', 'big rain', 'heavy rain']::text[],
     3, null, '[]'::jsonb, null,
     'We say heavy rain.', 'heavy rain እንላለን።'),
    (v_quiz_id, 2, 'choice', false, '"There was a lot of _____ traffic on the road to Adama this morning."', '"There was a lot of _____ traffic on the road to Adama this morning."',
     array['strong', 'big', 'heavy', 'rich']::text[],
     array['strong', 'big', 'heavy', 'rich']::text[],
     2, null, '[]'::jsonb, null,
     'heavy traffic.', 'heavy traffic።'),
    (v_quiz_id, 3, 'choice', false, '"Amharic has a _____ vocabulary and a long written history."', '"Amharic has a _____ vocabulary and a long written history."',
     array['rich', 'heavy', 'strong', 'big']::text[],
     array['rich', 'heavy', 'strong', 'big']::text[],
     0, null, '[]'::jsonb, null,
     'rich vocabulary.', 'rich vocabulary።'),
    (v_quiz_id, 4, 'choice', false, '"He speaks English with a _____ accent."', '"He speaks English with a _____ accent."',
     array['heavy', 'big', 'rich', 'strong']::text[],
     array['heavy', 'big', 'rich', 'strong']::text[],
     3, null, '[]'::jsonb, null,
     'strong accent (a very noticeable accent).', 'strong accent።'),
    (v_quiz_id, 5, 'choice', false, '"Failing the exam was a _____ disappointment for her."', '"Failing the exam was a _____ disappointment for her."',
     array['heavy', 'big', 'rich', 'strong']::text[],
     array['heavy', 'big', 'rich', 'strong']::text[],
     1, null, '[]'::jsonb, null,
     'big disappointment.', 'big disappointment።'),
    (v_quiz_id, 6, 'choice', false, '"Please don''t _____ a noise; the baby is sleeping."', '"Please don''t _____ a noise; the baby is sleeping."',
     array['do', 'take', 'make', 'have']::text[],
     array['do', 'take', 'make', 'have']::text[],
     2, null, '[]'::jsonb, null,
     'make a noise.', 'make a noise።'),
    (v_quiz_id, 7, 'choice', false, '"I always _____ my homework before dinner."', '"I always _____ my homework before dinner."',
     array['make', 'give', 'take', 'do']::text[],
     array['make', 'give', 'take', 'do']::text[],
     3, null, '[]'::jsonb, null,
     'do homework (a task).', 'do homework።'),
    (v_quiz_id, 8, 'choice', false, '"It''s time to _____ a decision about university."', '"It''s time to _____ a decision about university."',
     array['do', 'bring', 'take part', 'make']::text[],
     array['do', 'bring', 'take part', 'make']::text[],
     3, null, '[]'::jsonb, null,
     'make a decision.', 'make a decision።'),
    (v_quiz_id, 9, 'choice', false, '"Success _____ hard work."', '"Success _____ hard work."',
     array['depends of', 'depends on', 'depends in', 'depends at']::text[],
     array['depends of', 'depends on', 'depends in', 'depends at']::text[],
     1, null, '[]'::jsonb, null,
     'depend on.', 'depend on።'),
    (v_quiz_id, 10, 'choice', false, '"My sister decided to name her child _____ his grandfather."', '"My sister decided to name her child _____ his grandfather."',
     array['for', 'on', 'up', 'after']::text[],
     array['for', 'on', 'up', 'after']::text[],
     3, null, '[]'::jsonb, null,
     'name someone after = give the same name as.', 'name after = በሌላ ሰው ስም መሰየም።'),
    (v_quiz_id, 11, 'choice', false, '"Her child **takes after** his father." This means the child ...', '"Her child **takes after** his father." This means the child ...',
     array['looks or behaves like his father', 'follows his father everywhere', 'takes things from his father', 'lives after his father']::text[],
     array['looks or behaves like his father', 'follows his father everywhere', 'takes things from his father', 'lives after his father']::text[],
     0, null, '[]'::jsonb, null,
     'take after = resemble an older relative.', 'take after = መምሰል።'),
    (v_quiz_id, 12, 'choice', false, '"She finds it hard to imagine **bringing up** her first child." Bringing up means ...', '"She finds it hard to imagine **bringing up** her first child." Bringing up means ...',
     array['raising and caring for', 'carrying', 'calling', 'naming']::text[],
     array['raising and caring for', 'carrying', 'calling', 'naming']::text[],
     0, null, '[]'::jsonb, null,
     'bring up = raise a child.', 'bring up = ማሳደግ።'),
    (v_quiz_id, 13, 'choice', false, '"With my mother''s help she **carried on**." Carried on means ...', '"With my mother''s help she **carried on**." Carried on means ...',
     array['stopped', 'continued', 'cried', 'moved house']::text[],
     array['stopped', 'continued', 'cried', 'moved house']::text[],
     1, null, '[]'::jsonb, null,
     'carry on = continue.', 'carry on = መቀጠል።'),
    (v_quiz_id, 14, 'choice', false, '"I will **call** you **up** as soon as I can." Call up means ...', '"I will **call** you **up** as soon as I can." Call up means ...',
     array['visit', 'telephone', 'wake up', 'invite to a party']::text[],
     array['visit', 'telephone', 'wake up', 'invite to a party']::text[],
     1, null, '[]'::jsonb, null,
     'call up = phone someone.', 'call up = መደወል።'),
    (v_quiz_id, 15, 'choice', false, '"The meeting was _____ until next week because the manager was ill."', '"The meeting was _____ until next week because the manager was ill."',
     array['taken after', 'put on', 'put off', 'given up']::text[],
     array['taken after', 'put on', 'put off', 'given up']::text[],
     2, null, '[]'::jsonb, null,
     'put off = postpone.', 'put off = ማስተላለፍ።'),
    (v_quiz_id, 16, 'choice', false, '"We _____ fuel in the middle of the road."', '"We _____ fuel in the middle of the road."',
     array['ran into', 'ran out of', 'looked after', 'carried on']::text[],
     array['ran into', 'ran out of', 'looked after', 'carried on']::text[],
     1, null, '[]'::jsonb, null,
     'run out of = have no more left.', 'run out of = ማለቅ።'),
    (v_quiz_id, 17, 'choice', false, '"Don''t _____! You are almost at the end of the race."', '"Don''t _____! You are almost at the end of the race."',
     array['call up', 'bring up', 'give up', 'let up']::text[],
     array['call up', 'bring up', 'give up', 'let up']::text[],
     2, null, '[]'::jsonb, null,
     'give up = stop trying.', 'give up = መተው።'),
    (v_quiz_id, 18, 'choice', false, '"He was offered the job, but he _____ it _____ because the salary was low."', '"He was offered the job, but he _____ it _____ because the salary was low."',
     array['took / after', 'turned / down', 'called / up', 'put / on']::text[],
     array['took / after', 'turned / down', 'called / up', 'put / on']::text[],
     1, null, '[]'::jsonb, null,
     'turn down = refuse.', 'turn down = አለመቀበል።');
end
$migration$;
