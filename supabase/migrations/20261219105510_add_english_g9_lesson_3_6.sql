-- Lesson 3.6 Speaking: Asking for and Giving Opinions
-- english / grade 9 / Unit Three
-- Generated from content/lessons/english/grade-9/unit-3/3-6.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '3.6') then
    raise exception 'Lesson 3.6 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '3.6', '3-6', 6, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '3-6', sort_order = 6, section_code = '3.6',
    section_title_en = 'Speaking: Asking for and Giving Opinions', section_title_am = 'ንግግር፦ አስተያየት መጠየቅና መስጠት',
    title_en = 'Speaking: Asking for and Giving Opinions', title_am = 'ንግግር፦ አስተያየት መጠየቅና መስጠት',
    summary_en = 'Talk about the causes and solutions of road accidents, and learn the expressions for asking for and giving opinions (strong and weak).', summary_am = 'ስለ መንገድ አደጋ መንስኤዎችና መፍትሔዎች መወያየት፣ እና አስተያየት ለመጠየቅና ለመስጠት የሚያገለግሉ አገላለጾችን (ጠንካራና ለስላሳ) መማር።',
    minutes = 9, main_topics = '[{"title":{"en":"Asking for an opinion","am":"አስተያየት መጠየቅ"},"points":[{"en":"What do you think of/about...? What are your thoughts on...? How do you feel about...?","am":"ለመጠየቅ፦ What do you think of/about...? What are your thoughts on...? How do you feel about...?"},{"en":"What is your opinion on...? Don''t you think so? Do you agree that...?","am":"ተጨማሪ፦ What is your opinion on...? Don''t you think so? Do you agree that...?"},{"en":"After of/about/on: a noun or -ing (How do you feel about walking?).","am":"ከ of/about/on በኋላ፦ ስም ወይም -ing (How do you feel about walking?)።"}]},{"title":{"en":"Giving an opinion","am":"አስተያየት መስጠት"},"points":[{"en":"Strong: I''m absolutely certain that / I''m convinced that / I strongly believe that / I don''t doubt that.","am":"ጠንካራ፦ I''m absolutely certain that / I''m convinced that / I strongly believe that / I don''t doubt that።"},{"en":"Normal: I think / I believe / In my view / As I see it / From my point of view.","am":"መደበኛ፦ I think / I believe / In my view / As I see it / From my point of view።"},{"en":"Soft: It seems to me that / It strikes me that / My impression is that.","am":"ለስላሳ፦ It seems to me that / It strikes me that / My impression is that።"},{"en":"\"I can''t agree more\" = I agree completely. Say \"I agree\", never \"I am agree\".","am":"\"I can''t agree more\" = ሙሉ በሙሉ እስማማለሁ። \"I agree\" በሉ፤ \"I am agree\" አትበሉ።"}]},{"title":{"en":"Road accidents: ideas","am":"የመንገድ አደጋ፦ ሐሳቦች"},"points":[{"en":"Causes: breaking traffic rules, overloading, poor roads, careless pedestrians.","am":"መንስኤዎች፦ ሕግ መጣስ፣ ከአቅም በላይ መጫን፣ ደካማ መንገዶች፣ ጥንቃቄ የጎደላቸው እግረኞች።"},{"en":"Solutions: respecting rules, law enforcement, awareness creation, road maintenance.","am":"መፍትሔዎች፦ ሕግ ማክበር፣ ሕግ ማስከበር፣ ግንዛቤ መፍጠር፣ የመንገድ ጥገና።"}]}]'::jsonb, glossary = '[{"term":{"en":"opinion","am":"አስተያየት"},"definition":{"en":"What a person thinks or believes about something; not a fact.","am":"አንድ ሰው ስለ አንድ ነገር የሚያስበው ወይም የሚያምነው፤ እውነታ አይደለም።"}},{"term":{"en":"certain","am":"እርግጠኛ"},"definition":{"en":"Completely sure about something.","am":"ስለ አንድ ነገር ሙሉ በሙሉ እርግጠኛ መሆን።"}},{"term":{"en":"tentative","am":"ለስላሳ / ያልተረጋገጠ"},"definition":{"en":"Not sure; said in a careful, soft way (e.g. It seems to me that...).","am":"እርግጠኛ ያልሆነ፤ በጥንቃቄና በለስላሳ መንገድ የሚነገር (ለምሳሌ It seems to me that...)።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Causes and solutions of road accidents', 'የመንገድ አደጋ መንስኤዎችና መፍትሔዎች', 'route',
     '[{"type":"paragraph","text":{"en":"Before giving your **opinion** on a problem, you need ideas. Here are the main causes of road traffic accidents in Ethiopia and their solutions.","am":"ስለ አንድ ችግር **አስተያየት (opinion)** ከመስጠታችሁ በፊት ሐሳብ ያስፈልጋችኋል። በኢትዮጵያ የመንገድ ትራፊክ አደጋ ዋና መንስኤዎችና መፍትሔዎቻቸው እነሆ።"}},{"type":"table","headers":[{"en":"Cause","am":"መንስኤ"},{"en":"Solution","am":"መፍትሔ"}],"rows":[[{"en":"breaking traffic rules (speeding, drunk driving)","am":"የትራፊክ ሕግ መጣስ (ፍጥነት፣ ጠጥቶ ማሽከርከር)"},{"en":"respecting traffic rules, law enforcement","am":"ሕግን ማክበር፣ ሕግ ማስከበር"}],[{"en":"overloading vehicles","am":"ከአቅም በላይ መጫን"},{"en":"checking loads, awareness creation","am":"ጭነትን መቆጣጠር፣ ግንዛቤ መፍጠር"}],[{"en":"poor quality of roads","am":"ደካማ የመንገድ ጥራት"},{"en":"road maintenance","am":"የመንገድ ጥገና"}],[{"en":"careless pedestrians","am":"ጥንቃቄ የጎደላቸው እግረኞች"},{"en":"teaching road safety, a highway code for pedestrians","am":"የመንገድ ደኅንነት ትምህርት፣ የእግረኞች መመሪያ"}]]},{"type":"tip","title":{"en":"Speaking pattern","am":"የንግግር አወቃቀር"},"text":{"en":"Cause: \"Several people **lose their lives** because drivers break the rules.\" Solution: \"The government **must** maintain the roads.\"","am":"መንስኤ፦ \"Several people **lose their lives** because drivers break the rules.\" መፍትሔ፦ \"The government **must** maintain the roads.\""}}]'::jsonb),
    (v_lesson_id, 2, 'The dialogue: Tedla and Selamu', 'ውይይቱ፦ ተድላና ሰላሙ', 'users',
     '[{"type":"paragraph","text":{"en":"In the module, Tedla and Selamu discuss road accidents. Read part of it and notice the **opinion** words in bold.","am":"በሞጁሉ ውስጥ ተድላና ሰላሙ ስለ መንገድ አደጋ ይወያያሉ። ከፊሉን አንብቡና በደማቅ የተጻፉትን የ**አስተያየት** ቃላት አስተውሉ።"}},{"type":"example","title":{"en":"Dialogue","am":"ውይይት"},"text":{"en":"**Tedla:** I am worried that road traffic accidents are increasing alarmingly in our country.\n**Selamu:** Sure, I''ve a similar concern.\n**Tedla:** But **I don''t think** the concerned bodies are serious about the problem.\n**Selamu:** Nor do I. **I think** there must be something we should do about it. But **what do you think** we can do as citizens?\n**Tedla:** One thing we can do is to participate in law enforcement activities. **Don''t you think so?**\n**Selamu:** **I can''t agree more!**","am":"**Tedla:** I am worried that road traffic accidents are increasing alarmingly in our country.\n**Selamu:** Sure, I''ve a similar concern.\n**Tedla:** But **I don''t think** the concerned bodies are serious about the problem.\n**Selamu:** Nor do I. **I think** there must be something we should do about it. But **what do you think** we can do as citizens?\n**Tedla:** One thing we can do is to participate in law enforcement activities. **Don''t you think so?**\n**Selamu:** **I can''t agree more!**\n\n(ተድላ የአደጋው መጨመር ያሳስበዋል፤ ሰላሙም ይስማማል። ዜጎች ሕግ በማስከበር መሳተፍ እንደሚችሉ ይወያያሉ።)"}},{"type":"list","items":[{"en":"**What do you think** ...? / **Don''t you think so?** = asking for an opinion","am":"**What do you think** ...? / **Don''t you think so?** = አስተያየት መጠየቅ"},{"en":"**I think** ... / **I don''t think** ... = giving an opinion","am":"**I think** ... / **I don''t think** ... = አስተያየት መስጠት"},{"en":"**I can''t agree more!** = very strong agreement (I agree completely)","am":"**I can''t agree more!** = በጣም ጠንካራ መስማማት (ሙሉ በሙሉ እስማማለሁ)"}]}]'::jsonb),
    (v_lesson_id, 3, 'Asking for an opinion', 'አስተያየት መጠየቅ', 'circle-help',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Opinion","am":"አስተያየት (Opinion)"},"text":{"en":"An **opinion** is what a person thinks or believes about something. It is not a fact: other people may think differently.","am":"**አስተያየት (opinion)** አንድ ሰው ስለ አንድ ነገር የሚያስበው ወይም የሚያምነው ነው። እውነታ (fact) አይደለም፤ ሌሎች በተለየ ሊያስቡ ይችላሉ።"}},{"type":"terms","title":{"en":"Questions that ask for an opinion","am":"አስተያየት የሚጠይቁ ጥያቄዎች"},"items":[{"en":"What do you think of / about ...?","am":"What do you think of / about ...? (ስለ ... ምን ታስባላችሁ?)"},{"en":"What are your thoughts on ...?","am":"What are your thoughts on ...? (በ... ላይ ሐሳባችሁ ምንድን ነው?)"},{"en":"How do you feel about ...?","am":"How do you feel about ...? (ስለ ... ምን ይሰማችኋል?)"},{"en":"What is your opinion on ...?","am":"What is your opinion on ...? (በ... ላይ አስተያየታችሁ ምንድን ነው?)"},{"en":"Don''t you think so? / Don''t you feel so?","am":"Don''t you think so? / Don''t you feel so? (እንደዚያ አታስቡም?)"},{"en":"Do you agree that ...?","am":"Do you agree that ...? (... በሚለው ትስማማላችሁ?)"}]},{"type":"tip","title":{"en":"Grammar after the question","am":"ከጥያቄው በኋላ የሚመጣው"},"text":{"en":"After **of / about / on** use a noun or -ing: \"What do you think of **the new rule**?\", \"How do you feel about **walking** to school?\"","am":"ከ**of / about / on** በኋላ ስም ወይም -ing ይመጣል፦ \"What do you think of **the new rule**?\", \"How do you feel about **walking** to school?\""}}]'::jsonb),
    (v_lesson_id, 4, 'Giving an opinion: how sure are you?', 'አስተያየት መስጠት፦ ምን ያህል እርግጠኛ ናችሁ?', 'scale',
     '[{"type":"paragraph","text":{"en":"Opinion phrases show how **certain** you are. Choose a strong phrase when you are very sure, and a soft (**tentative**) phrase when you are not.","am":"የአስተያየት አገላለጾች ምን ያህል **እርግጠኛ (certain)** እንደሆናችሁ ያሳያሉ። በጣም እርግጠኛ ስትሆኑ ጠንካራ አገላለጽ፣ እርግጠኛ ካልሆናችሁ ለስላሳ (**tentative**) አገላለጽ ምረጡ።"}},{"type":"table","headers":[{"en":"How sure?","am":"ምን ያህል?"},{"en":"Expressions","am":"አገላለጾች"}],"rows":[[{"en":"Very sure (strong)","am":"በጣም እርግጠኛ (ጠንካራ)"},{"en":"I''m absolutely certain that... / I''m convinced that... / I strongly believe that... / I don''t doubt that... / I feel certain that...","am":"I''m absolutely certain that... / I''m convinced that... / I strongly believe that... / I don''t doubt that... / I feel certain that..."}],[{"en":"Normal","am":"መደበኛ"},{"en":"I think... / I believe... / In my view,... / As I see it,... / From my point of view,... / From my perspective,...","am":"I think... / I believe... / In my view,... / As I see it,... / From my point of view,... / From my perspective,..."}],[{"en":"Soft (tentative)","am":"ለስላሳ"},{"en":"It seems to me that... / It strikes me that... / My impression is that... / I''m fairly certain that... / I would have thought that...","am":"It seems to me that... / It strikes me that... / My impression is that... / I''m fairly certain that... / I would have thought that..."}],[{"en":"Negative opinion","am":"አሉታዊ"},{"en":"I don''t think (that)... (NOT \"I think ... not\")","am":"I don''t think (that)... (NOT \"I think ... not\")"}]]},{"type":"example","title":{"en":"Example","am":"ምሳሌ"},"text":{"en":"\"**I strongly believe that** we can reduce road accidents through law enforcement.\" (very sure)\n\"**It seems to me that** students'' traffic policing is useful.\" (less sure)","am":"\"**I strongly believe that** we can reduce road accidents through law enforcement.\" (በጣም እርግጠኛ)\n\"**It seems to me that** students'' traffic policing is useful.\" (ያነሰ እርግጠኝነት)"}}]'::jsonb),
    (v_lesson_id, 5, 'Common mistakes and exam tips', 'የተለመዱ ስሕተቶችና የፈተና ምክሮች', 'lightbulb',
     '[{"type":"table","headers":[{"en":"Wrong","am":"ስሕተት"},{"en":"Right","am":"ትክክል"}],"rows":[[{"en":"I am agree with you.","am":"I am agree with you."},{"en":"I agree with you.","am":"I agree with you."}],[{"en":"According to me, ...","am":"According to me, ..."},{"en":"In my opinion, ... / In my view, ...","am":"In my opinion, ... / In my view, ..."}],[{"en":"I think it is not a good idea.","am":"I think it is not a good idea."},{"en":"I don''t think it is a good idea.","am":"I don''t think it is a good idea."}],[{"en":"What do you think about to go?","am":"What do you think about to go?"},{"en":"What do you think about going?","am":"What do you think about going?"}]]},{"type":"keypoint","variant":"important","title":{"en":"Exam tip: dialogue completion","am":"የፈተና ምክር፦ ውይይት ማሟላት"},"text":{"en":"In dialogue questions, read the line **after** the blank. If the next speaker gives a reason that supports the idea, the blank is agreement; if it gives the opposite idea, it is disagreement.","am":"በውይይት ጥያቄዎች ከክፍት ቦታው **በኋላ** ያለውን መስመር አንብቡ። ቀጣዩ ተናጋሪ ሐሳቡን የሚደግፍ ምክንያት ከሰጠ መልሱ መስማማት ነው፤ ተቃራኒ ሐሳብ ከሰጠ አለመስማማት ነው።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Speaking: Asking for and Giving Opinions', 'ፈተና፦ ንግግር፦ አስተያየት መጠየቅና መስጠት', 'National-exam style: choose the best answer (A–D).', 'የብሔራዊ ፈተና ዓይነት፦ ትክክለኛውን መልስ (A–D) ምረጡ።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which expression is used to ASK for an opinion?', 'አስተያየት ለመጠየቅ የሚያገለግለው የትኛው ነው?',
     array['In my view, ...', 'What are your thoughts on ...?', 'I strongly believe that ...', 'As I see it, ...']::text[],
     array['In my view, ...', 'What are your thoughts on ...?', 'I strongly believe that ...', 'As I see it, ...']::text[],
     1, null, '[]'::jsonb, null,
     '"What are your thoughts on...?" is a question asking for someone''s opinion. The others give an opinion.', '"What are your thoughts on...?" የሌላውን አስተያየት የሚጠይቅ ጥያቄ ነው። ሌሎቹ አስተያየት ይሰጣሉ።'),
    (v_quiz_id, 2, 'choice', false, 'Which expression shows the STRONGEST certainty?', 'ከፍተኛውን እርግጠኝነት የሚያሳየው የትኛው ነው?',
     array['I''m absolutely certain that ...', 'My impression is that ...', 'It seems to me that ...', 'I would have thought that ...']::text[],
     array['I''m absolutely certain that ...', 'My impression is that ...', 'It seems to me that ...', 'I would have thought that ...']::text[],
     0, null, '[]'::jsonb, null,
     '"Absolutely certain" means completely sure. The others are soft (tentative).', '"Absolutely certain" ሙሉ በሙሉ እርግጠኛ ማለት ነው። ሌሎቹ ለስላሳ ናቸው።'),
    (v_quiz_id, 3, 'choice', false, 'Selamu: "I can''t agree more!" This means Selamu ...', 'ሰላሙ፦ "I can''t agree more!" ይህ ማለት ሰላሙ ...',
     array['agrees completely', 'disagrees completely', 'has no opinion', 'is asking a question']::text[],
     array['agrees completely', 'disagrees completely', 'has no opinion', 'is asking a question']::text[],
     0, null, '[]'::jsonb, null,
     '"I can''t agree more" = it is impossible to agree more than I do, so he agrees completely.', '"I can''t agree more" = ከዚህ በላይ መስማማት አልችልም፤ ስለዚህ ሙሉ በሙሉ ይስማማል።'),
    (v_quiz_id, 4, 'choice', false, 'Choose the correct sentence.', 'ትክክለኛውን ዓረፍተ ነገር ምረጡ።',
     array['I am agree with your idea.', 'I agreeing with your idea.', 'I agree with your idea.', 'I am agreed your idea.']::text[],
     array['I am agree with your idea.', 'I agreeing with your idea.', 'I agree with your idea.', 'I am agreed your idea.']::text[],
     2, null, '[]'::jsonb, null,
     '"Agree" is a verb, so we don''t use "am" before it: I agree with you.', '"Agree" ግስ ስለሆነ ከፊቱ "am" አንጠቀምም፦ I agree with you።'),
    (v_quiz_id, 5, 'choice', false, 'Choose the best way to give a NEGATIVE opinion.', 'አሉታዊ አስተያየት ለመስጠት ምርጡን ምረጡ።',
     array['I think it is not a good idea.', 'I don''t think it is a good idea.', 'I not think it is a good idea.', 'I think not it is a good idea.']::text[],
     array['I think it is not a good idea.', 'I don''t think it is a good idea.', 'I not think it is a good idea.', 'I think not it is a good idea.']::text[],
     1, null, '[]'::jsonb, null,
     'In English we usually make "think" negative: "I don''t think it is..."', 'በእንግሊዝኛ ብዙውን ጊዜ "think"ን አሉታዊ እናደርጋለን፦ "I don''t think it is..."'),
    (v_quiz_id, 6, 'choice', false, 'A: "_____ the new traffic law?"
B: "I think it will save many lives."', 'A: "_____ the new traffic law?"
B: "I think it will save many lives."',
     array['What do you think of', 'Do you like to', 'How often do you see', 'Why don''t you agree']::text[],
     array['What do you think of', 'Do you like to', 'How often do you see', 'Why don''t you agree']::text[],
     0, null, '[]'::jsonb, null,
     'B gives an opinion about the law, so A asked for an opinion: "What do you think of the new traffic law?"', 'B ስለ ሕጉ አስተያየት ይሰጣል፤ ስለዚህ A አስተያየት ጠይቋል፦ "What do you think of the new traffic law?"'),
    (v_quiz_id, 7, 'choice', false, '"How do you feel about _____ to school on foot?"', '"How do you feel about _____ to school on foot?"',
     array['go', 'to go', 'went', 'going']::text[],
     array['go', 'to go', 'went', 'going']::text[],
     3, null, '[]'::jsonb, null,
     'After the preposition "about" we use the -ing form: going.', 'ከመስተዋድድ "about" በኋላ -ing እንጠቀማለን፦ going።'),
    (v_quiz_id, 8, 'choice', false, 'Tedla: "One thing we can do is to take part in law enforcement. Don''t you think so?"
What is Tedla doing with "Don''t you think so?"', 'ተድላ "Don''t you think so?" ሲል ምን እያደረገ ነው?',
     array['Asking for the listener''s opinion', 'Apologizing', 'Refusing an offer', 'Giving an order']::text[],
     array['Asking for the listener''s opinion', 'Apologizing', 'Refusing an offer', 'Giving an order']::text[],
     0, null, '[]'::jsonb, null,
     '"Don''t you think so?" invites the listener to agree or give an opinion.', '"Don''t you think so?" አድማጩ እንዲስማማ ወይም አስተያየት እንዲሰጥ ይጋብዛል።'),
    (v_quiz_id, 9, 'choice', false, 'Which expression is TENTATIVE (not very sure)?', 'ለስላሳ (በጣም እርግጠኛ ያልሆነ) የትኛው ነው?',
     array['I''m convinced that ...', 'I don''t doubt that ...', 'It strikes me that ...', 'I strongly believe that ...']::text[],
     array['I''m convinced that ...', 'I don''t doubt that ...', 'It strikes me that ...', 'I strongly believe that ...']::text[],
     2, null, '[]'::jsonb, null,
     '"It strikes me that" is a soft way to give an opinion. The others are strong.', '"It strikes me that" አስተያየትን በለስላሳ የመስጫ መንገድ ነው። ሌሎቹ ጠንካራ ናቸው።'),
    (v_quiz_id, 10, 'choice', false, '"The price of essential goods is almost doubling. _____, the government should encourage production of these goods."', '"The price of essential goods is almost doubling. _____, the government should encourage production of these goods."',
     array['What do you think', 'In my view', 'How do you feel', 'Don''t you think so']::text[],
     array['What do you think', 'In my view', 'How do you feel', 'Don''t you think so']::text[],
     1, null, '[]'::jsonb, null,
     'The blank begins a statement of opinion, so we need "In my view," (a giving-opinion phrase).', 'ክፍት ቦታው አስተያየት የሚሰጥ ዓረፍተ ነገር ይጀምራል፤ ስለዚህ "In my view," ያስፈልጋል።'),
    (v_quiz_id, 11, 'choice', false, 'Which one is an OPINION, not a fact?', 'እውነታ ሳይሆን አስተያየት የሆነው የትኛው ነው?',
     array['Addis Ababa is the capital of Ethiopia.', 'Water boils at 100°C.', 'I believe walking is the best exercise.', 'A week has seven days.']::text[],
     array['Addis Ababa is the capital of Ethiopia.', 'Water boils at 100°C.', 'I believe walking is the best exercise.', 'A week has seven days.']::text[],
     2, null, '[]'::jsonb, null,
     '"I believe..." shows a personal opinion; others can disagree. The other sentences are facts.', '"I believe..." የግል አስተያየት ያሳያል፤ ሌሎች ላይስማሙ ይችላሉ። ሌሎቹ እውነታዎች ናቸው።'),
    (v_quiz_id, 12, 'choice', false, 'Choose the correct phrase.', 'ትክክለኛውን አገላለጽ ምረጡ።',
     array['From my point of view, ...', 'From my point of views, ...', 'In my point of view of, ...', 'According to my point, ...']::text[],
     array['From my point of view, ...', 'From my point of views, ...', 'In my point of view of, ...', 'According to my point, ...']::text[],
     0, null, '[]'::jsonb, null,
     'The correct fixed phrase is "From my point of view".', 'ትክክለኛው ቋሚ አገላለጽ "From my point of view" ነው።'),
    (v_quiz_id, 13, 'choice', false, 'A: "I think pedestrians should be educated about road safety rules."
B: "_____ Some countries have a highway code for pedestrians."', 'A: "I think pedestrians should be educated about road safety rules."
B: "_____ Some countries have a highway code for pedestrians."',
     array['I beg to differ.', 'No way!', 'Definitely!', 'I''m not so sure.']::text[],
     array['I beg to differ.', 'No way!', 'Definitely!', 'I''m not so sure.']::text[],
     2, null, '[]'::jsonb, null,
     'B adds a supporting fact, so B agrees: "Definitely!"', 'B የሚደግፍ እውነታ ይጨምራል፤ ስለዚህ ይስማማል፦ "Definitely!"'),
    (v_quiz_id, 14, 'choice', false, 'Which is NOT a solution to road traffic accidents?', 'ከሚከተሉት ለመንገድ አደጋ መፍትሔ ያልሆነው የትኛው ነው?',
     array['Road maintenance', 'Awareness creation', 'Overloading vehicles', 'Respecting traffic rules']::text[],
     array['Road maintenance', 'Awareness creation', 'Overloading vehicles', 'Respecting traffic rules']::text[],
     2, null, '[]'::jsonb, null,
     'Overloading is a CAUSE of accidents, not a solution.', 'ከአቅም በላይ መጫን የአደጋ መንስኤ እንጂ መፍትሔ አይደለም።'),
    (v_quiz_id, 15, 'choice', false, '"_____ that you should move to your new work place with your family." Choose the STRONG opinion.', '"_____ that you should move to your new work place with your family." Choose the STRONG opinion.',
     array['It seems to me', 'I would have thought', 'My impression is', 'I''m convinced']::text[],
     array['It seems to me', 'I would have thought', 'My impression is', 'I''m convinced']::text[],
     3, null, '[]'::jsonb, null,
     '"I''m convinced that" is strong. The others are soft.', '"I''m convinced that" ጠንካራ ነው። ሌሎቹ ለስላሳ ናቸው።');
end
$migration$;
