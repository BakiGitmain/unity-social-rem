-- Lesson 1.2.3 Classification of Maps
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-3.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

do $migration$
declare
  v_grade_id  uuid;
  v_unit_id   uuid;
  v_lesson_id uuid;
  v_quiz_id   uuid;
begin
  select g.id into v_grade_id
    from public.grades g join public.subjects s on s.id = g.subject_id
   where s.slug = 'geography' and g.number = 9;
  if v_grade_id is null then
    raise exception 'Grade 9 of subject geography does not exist';
  end if;

  -- Create the unit if it does not exist yet.
  insert into public.units (grade_id, number, slug, label_en, label_am, title_en, title_am, description_en, description_am)
  values (v_grade_id, 1, 'unit-1', 'Unit One', 'ምዕራፍ አንድ', 'The Concept of Geography and Map-Reading', 'የጂኦግራፊ ጽንሰ ሐሳብ እና ካርታ ንባብ', 'What geography is, how it became a science, its branches and scope, and how to read maps.', 'ጂኦግራፊ ምን እንደሆነ፣ እንዴት ሳይንስ እንደሆነ፣ ቅርንጫፎቹና ወሰኑ፣ እንዲሁም ካርታ እንዴት እንደሚነበብ።')
  on conflict (grade_id, number) do nothing;
  select id into v_unit_id from public.units where grade_id = v_grade_id and number = 1;

  -- Never duplicate a lesson.
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.3') then
    raise exception 'Lesson 1.2.3 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.3', '1-2-3', 10, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-3', sort_order = 10, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Classification of Maps', title_am = 'የካርታዎች ምደባ',
    summary_en = 'Maps are classified by purpose (general-purpose vs specific-purpose/thematic) and by scale (large, medium and small scale). Includes the big exam trap: a bigger denominator means a smaller scale.', summary_am = 'ካርታዎች በዓላማ (አጠቃላይ ዓላማ እና ልዩ ዓላማ/ጭብጣዊ) እና በመለኪያ (ትልቅ፣ መካከለኛና ትንሽ መለኪያ) ይመደባሉ። ትልቁን የፈተና ወጥመድ ይዟል፦ ትልቅ ተከፋይ (denominator) ማለት ትንሽ መለኪያ ነው።',
    minutes = 8, main_topics = '[{"title":{"en":"By purpose","am":"በዓላማ"},"points":[{"en":"General-purpose (topographic): many topics, less detail.","am":"አጠቃላይ (የመልክዓ ምድር)፦ ብዙ ርዕሶች፣ ትንሽ ዝርዝር።"},{"en":"Specific-purpose = thematic/topical/statistical: one topic (soil, vegetation, climate).","am":"ልዩ ዓላማ = ጭብጣዊ/ርዕሳዊ/ስታቲስቲካዊ፦ አንድ ርዕስ (አፈር፣ ዕፅዋት፣ የአየር ንብረት)።"}]},{"title":{"en":"By scale","am":"በመለኪያ"},"points":[{"en":"Large ≥ 1:50,000; medium 1:50,000–1:250,000; small ≤ 1:250,000.","am":"ትልቅ ≥ 1:50,000፤ መካከለኛ 1:50,000–1:250,000፤ ትንሽ ≤ 1:250,000።"},{"en":"**Bigger denominator = smaller scale.**","am":"**ትልቅ ተከፋይ = ትንሽ መለኪያ።**"}]}]'::jsonb, glossary = '[{"term":{"en":"General-purpose map","am":"አጠቃላይ ዓላማ ያለው ካርታ"},"definition":{"en":"A map showing many kinds of information at lower detail, e.g. a topographic map.","am":"ብዙ ዓይነት መረጃዎችን በዝቅተኛ ዝርዝር የሚያሳይ ካርታ፤ ለምሳሌ የመልክዓ ምድር ካርታ።"}},{"term":{"en":"Specific-purpose map","am":"ልዩ ዓላማ ያለው ካርታ"},"definition":{"en":"A map showing one topic in detail; also called thematic, topical or statistical.","am":"አንድን ርዕስ በዝርዝር የሚያሳይ ካርታ፤ ጭብጣዊ፣ ርዕሳዊ ወይም ስታቲስቲካዊ ተብሎም ይጠራል።"}},{"term":{"en":"topographic map","am":"የመልክዓ ምድር ካርታ"},"definition":{"en":"A general-purpose map showing relief and both natural and human-made features.","am":"ገጽታንና ተፈጥሯዊና ሰው ሠራሽ ገጽታዎችን የሚያሳይ አጠቃላይ ዓላማ ያለው ካርታ።"}},{"term":{"en":"Scale","am":"መለኪያ"},"definition":{"en":"A ratio showing how much the mapped area has been reduced.","am":"የተሳለው ቦታ ምን ያህል እንደተቀነሰ የሚያሳይ ጥምርታ።"}},{"term":{"en":"Anthropogenic","am":"ሰው ሠራሽ"},"definition":{"en":"Made by people (roads, buildings, railways).","am":"በሰው የተሠራ (መንገዶች፣ ሕንጻዎች፣ የባቡር ሐዲዶች)።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Two ways to classify', 'ሁለት የመመደቢያ መንገዶች', 'layers',
     '[{"type":"points","items":[{"icon":"target","title":{"en":"By purpose (function)","am":"በዓላማ (ተግባር)"},"text":{"en":"How much information and detail a map gives.","am":"ካርታው ምን ያህል መረጃና ዝርዝር እንደሚሰጥ።"}},{"icon":"ruler","title":{"en":"By scale","am":"በመለኪያ (Scale)"},"text":{"en":"How much the mapped area has been reduced.","am":"የተሳለው ቦታ ምን ያህል እንደተቀነሰ።"}}]}]'::jsonb),
    (v_lesson_id, 2, 'General-purpose maps', 'አጠቃላይ ዓላማ ያላቸው ካርታዎች', 'map',
     '[{"type":"keypoint","variant":"definition","title":{"en":"General-purpose map","am":"አጠቃላይ ዓላማ ያለው ካርታ (General-purpose map)"},"text":{"en":"A **general-purpose map** shows many kinds of information (natural AND human-made) at a lower level of detail.","am":"**አጠቃላይ ዓላማ ያለው ካርታ** ብዙ ዓይነት መረጃዎችን (ተፈጥሯዊና ሰው ሠራሽ) በዝቅተኛ ዝርዝር ያሳያል።"}},{"type":"example","title":{"en":"Best example","am":"ምርጥ ምሳሌ"},"text":{"en":"A **topographic map**: it shows relief, rivers, roads, towns and more.","am":"**የመልክዓ ምድር (Topographic) ካርታ**፦ ገጽታን፣ ወንዞችን፣ መንገዶችን፣ ከተሞችንና ሌሎችንም ያሳያል።"}}]'::jsonb),
    (v_lesson_id, 3, 'Specific-purpose (thematic) maps', 'ልዩ ዓላማ ያላቸው (ጭብጣዊ) ካርታዎች', 'leaf',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Specific-purpose map","am":"ልዩ ዓላማ ያለው ካርታ (Specific-purpose map)"},"text":{"en":"A **specific-purpose map** shows ONE topic in detail. It is also called a **thematic, topical or statistical map**.","am":"**ልዩ ዓላማ ያለው ካርታ** አንድን ርዕስ በዝርዝር ያሳያል። **ጭብጣዊ (Thematic)፣ ርዕሳዊ (Topical) ወይም ስታቲስቲካዊ ካርታ** ተብሎም ይጠራል።"}},{"type":"paragraph","text":{"en":"Examples: **soil maps, vegetation maps, climate maps, population maps**, urban development maps.","am":"ምሳሌዎች፦ **የአፈር፣ የዕፅዋት፣ የአየር ንብረት፣ የሕዝብ ካርታዎች**፣ የከተማ ልማት ካርታዎች።"}},{"type":"tip","title":{"en":"Quick test","am":"ፈጣን ፈተና"},"text":{"en":"**Many topics → general. One topic → thematic.**","am":"**ብዙ ርዕሶች → አጠቃላይ። አንድ ርዕስ → ጭብጣዊ።**"}}]'::jsonb),
    (v_lesson_id, 4, 'What is scale?', 'መለኪያ ምንድን ነው?', 'ruler',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Scale","am":"መለኪያ (Scale)"},"text":{"en":"**Scale** is a ratio that shows how much the mapped area has been reduced.","am":"**መለኪያ (Scale)** የተሳለው ቦታ ምን ያህል እንደተቀነሰ የሚያሳይ ጥምርታ ነው።"}},{"type":"paragraph","text":{"en":"1 : 50,000 means 1 cm on the map = 50,000 cm (500 m) on the ground.","am":"1 : 50,000 ማለት በካርታው 1 ሴ.ሜ = በመሬት ላይ 50,000 ሴ.ሜ (500 ሜ) ነው።"}}]'::jsonb),
    (v_lesson_id, 5, 'Large, medium and small scale', 'ትልቅ፣ መካከለኛና ትንሽ መለኪያ', 'scale',
     '[{"type":"table","headers":[{"en":"Class","am":"ምድብ"},{"en":"Scale","am":"መለኪያ"},{"en":"Area & detail","am":"ስፋትና ዝርዝር"},{"en":"Example","am":"ምሳሌ"}],"rows":[[{"en":"Large-scale","am":"ትልቅ መለኪያ"},{"en":"1:50,000 or larger (1:5,000, 1:10,000)","am":"1:50,000 ወይም ከዚያ የሚበልጥ (1:5,000፣ 1:10,000)"},{"en":"Small area, most detail","am":"ትንሽ ቦታ፣ ብዙ ዝርዝር"},{"en":"Map of Addis Ababa","am":"የአዲስ አበባ ካርታ"}],[{"en":"Medium-scale","am":"መካከለኛ መለኪያ"},{"en":"1:50,000 – 1:250,000","am":"1:50,000 – 1:250,000"},{"en":"Wider area, medium detail","am":"ሰፋ ያለ ቦታ፣ መካከለኛ ዝርዝር"},{"en":"Zone or region map","am":"የዞን ወይም የክልል ካርታ"}],[{"en":"Small-scale","am":"ትንሽ መለኪያ"},{"en":"1:250,000 or smaller (1:1,000,000)","am":"1:250,000 ወይም ከዚያ የሚያንስ (1:1,000,000)"},{"en":"Widest area, least detail","am":"በጣም ሰፊ ቦታ፣ ትንሽ ዝርዝር"},{"en":"Map of Ethiopia, Africa, world","am":"የኢትዮጵያ፣ የአፍሪካ፣ የዓለም ካርታ"}]]},{"type":"paragraph","text":{"en":"Large-scale maps show many **anthropogenic** (human-made) details: buildings, bends of roads, railways, highways. They are made for big cities.","am":"ትልቅ መለኪያ ያላቸው ካርታዎች ብዙ **ሰው ሠራሽ (Anthropogenic)** ዝርዝሮችን ያሳያሉ፦ ሕንጻዎች፣ የመንገድ ኩርባዎች፣ የባቡር ሐዲዶች፣ አውራ ጎዳናዎች። ለትላልቅ ከተሞች ይዘጋጃሉ።"}}]'::jsonb),
    (v_lesson_id, 6, 'The big exam trap', 'ትልቁ የፈተና ወጥመድ', 'target',
     '[{"type":"keypoint","variant":"important","title":{"en":"Bigger denominator = SMALLER scale","am":"ትልቅ ተከፋይ = ትንሽ መለኪያ"},"text":{"en":"1:1,000,000 is a **smaller** scale than 1:50,000, even though 1,000,000 is a bigger number.","am":"1,000,000 ትልቅ ቁጥር ቢሆንም 1:1,000,000 ከ1:50,000 **ያነሰ** መለኪያ ነው።"}},{"type":"worked","title":{"en":"Compare as fractions","am":"እንደ ክፍልፋይ አነጻጽሩ"},"problem":{"en":"Which scale is larger: 1:50,000 or 1:250,000?","am":"የትኛው መለኪያ ይበልጣል፦ 1:50,000 ወይስ 1:250,000?"},"steps":[{"text":{"en":"Write each scale as a fraction: 1/50,000 and 1/250,000.","am":"እያንዳንዱን መለኪያ እንደ ክፍልፋይ ጻፉ፦ 1/50,000 እና 1/250,000።"},"why":{"en":"A scale is a ratio, so it is a fraction.","am":"መለኪያ ጥምርታ ስለሆነ ክፍልፋይ ነው።"}},{"text":{"en":"1/50,000 > 1/250,000","am":"1/50,000 > 1/250,000"},"why":{"en":"The same top (1) divided into fewer parts is bigger.","am":"ተመሳሳይ ላይኛ ቁጥር (1) ለጥቂት ክፍሎች ሲካፈል ይበልጣል።"}}],"answer":{"en":"1:50,000 is the larger scale (more detail, smaller area).","am":"1:50,000 ትልቁ መለኪያ ነው (ብዙ ዝርዝር፣ ትንሽ ቦታ)።"}},{"type":"keypoint","variant":"note","title":{"en":"Class notes wording","am":"የክፍል ማስታወሻ አገላለጽ"},"text":{"en":"Notes say \"small scale = less than 1:250,000\". This means the **fraction** is smaller (denominator 250,000 or more).","am":"ማስታወሻው «ትንሽ መለኪያ = ከ1:250,000 ያነሰ» ይላል። ይህ ማለት **ክፍልፋዩ** ያንሳል (ተከፋዩ 250,000 ወይም ከዚያ በላይ) ማለት ነው።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Classification of Maps', 'ፈተና፦ የካርታዎች ምደባ', '10 questions, most in national-exam style.', '10 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'A soil map is an example of a:', 'የአፈር ካርታ የምን ምሳሌ ነው?',
     array['General-purpose map', 'Specific-purpose (thematic) map', 'Topographic map', 'Large-scale map only']::text[],
     array['አጠቃላይ ዓላማ ያለው ካርታ', 'ልዩ ዓላማ ያለው (ጭብጣዊ) ካርታ', 'የመልክዓ ምድር ካርታ', 'ትልቅ መለኪያ ካርታ ብቻ']::text[],
     1, null, '[]'::jsonb, null,
     'It shows one topic (soil) in detail.', 'አንድን ርዕስ (አፈር) በዝርዝር ያሳያል።'),
    (v_quiz_id, 2, 'choice', false, 'Which is the best example of a general-purpose map?', 'የአጠቃላይ ዓላማ ካርታ ምርጥ ምሳሌ የትኛው ነው?',
     array['Vegetation map', 'Climate map', 'Topographic map', 'Population map']::text[],
     array['የዕፅዋት ካርታ', 'የአየር ንብረት ካርታ', 'የመልክዓ ምድር ካርታ', 'የሕዝብ ካርታ']::text[],
     2, null, '[]'::jsonb, null,
     'A topographic map shows many natural and human-made features. The others show one topic.', 'የመልክዓ ምድር ካርታ ብዙ ተፈጥሯዊና ሰው ሠራሽ ገጽታዎችን ያሳያል። ሌሎቹ አንድ ርዕስ ያሳያሉ።'),
    (v_quiz_id, 3, 'choice', false, 'Which of these is the LARGEST scale?', 'ከሚከተሉት ትልቁ መለኪያ የትኛው ነው?',
     array['1:1,000,000', '1:250,000', '1:50,000', '1:5,000']::text[],
     array['1:1,000,000', '1:250,000', '1:50,000', '1:5,000']::text[],
     3, null, '[]'::jsonb, null,
     'The smallest denominator gives the largest fraction: 1/5,000 is the biggest.', 'ትንሹ ተከፋይ ትልቁን ክፍልፋይ ይሰጣል፦ 1/5,000 ትልቁ ነው።'),
    (v_quiz_id, 4, 'choice', false, 'A map of scale 1:1,000,000 is a:', 'መለኪያው 1:1,000,000 የሆነ ካርታ፦',
     array['Large-scale map', 'Medium-scale map', 'Small-scale map', 'Thematic map']::text[],
     array['ትልቅ መለኪያ ካርታ', 'መካከለኛ መለኪያ ካርታ', 'ትንሽ መለኪያ ካርታ', 'ጭብጣዊ ካርታ']::text[],
     2, null, '[]'::jsonb, null,
     '1:1,000,000 is smaller than 1:250,000, so it is small-scale (wide area, little detail).', '1:1,000,000 ከ1:250,000 ያንሳል፤ ስለዚህ ትንሽ መለኪያ ነው (ሰፊ ቦታ፣ ጥቂት ዝርዝር)።'),
    (v_quiz_id, 5, 'choice', false, 'Which map shows buildings and bends of roads in a city in the most detail?', 'በአንድ ከተማ ሕንጻዎችንና የመንገድ ኩርባዎችን በብዛት በዝርዝር የሚያሳየው ካርታ፦',
     array['Large-scale map', 'Medium-scale map', 'Small-scale map', 'World map']::text[],
     array['ትልቅ መለኪያ ካርታ', 'መካከለኛ መለኪያ ካርታ', 'ትንሽ መለኪያ ካርታ', 'የዓለም ካርታ']::text[],
     0, null, '[]'::jsonb, null,
     'Large-scale maps cover small areas with great detail.', 'ትልቅ መለኪያ ካርታዎች ትንሽ ቦታን በብዙ ዝርዝር ይሸፍናሉ።'),
    (v_quiz_id, 6, 'choice', false, 'A scale of 1:100,000 is classified as:', '1:100,000 መለኪያ የሚመደበው እንደ፦',
     array['Large-scale', 'Medium-scale', 'Small-scale', 'Not a scale']::text[],
     array['ትልቅ መለኪያ', 'መካከለኛ መለኪያ', 'ትንሽ መለኪያ', 'መለኪያ አይደለም']::text[],
     1, null, '[]'::jsonb, null,
     'It lies between 1:50,000 and 1:250,000.', 'በ1:50,000 እና በ1:250,000 መካከል ነው።'),
    (v_quiz_id, 7, 'choice', false, 'Scale is best defined as:', 'መለኪያ በተሻለ የሚተረጎመው፦',
     array['The title of a map', 'A ratio showing how much the mapped area has been reduced', 'The colour of a map', 'The direction of north']::text[],
     array['የካርታው ርዕስ', 'የተሳለው ቦታ ምን ያህል እንደተቀነሰ የሚያሳይ ጥምርታ', 'የካርታው ቀለም', 'የሰሜን አቅጣጫ']::text[],
     1, null, '[]'::jsonb, null,
     'Scale tells the degree of reduction.', 'መለኪያ የመቀነሱን መጠን ይነግራል።'),
    (v_quiz_id, 8, 'choice', false, 'Another name for a specific-purpose map is:', 'የልዩ ዓላማ ካርታ ሌላ ስም፦',
     array['Topographic map', 'Thematic map', 'General map', 'Sketch map']::text[],
     array['የመልክዓ ምድር ካርታ', 'ጭብጣዊ ካርታ', 'አጠቃላይ ካርታ', 'ንድፍ ካርታ']::text[],
     1, null, '[]'::jsonb, null,
     'Specific-purpose = thematic = topical = statistical.', 'ልዩ ዓላማ = ጭብጣዊ = ርዕሳዊ = ስታቲስቲካዊ።'),
    (v_quiz_id, 9, 'choice', false, 'As the scale gets smaller, the area covered:', 'መለኪያው እያነሰ ሲሄድ የሚሸፈነው ቦታ፦',
     array['Gets smaller and more detailed', 'Gets wider with less detail', 'Stays the same', 'Disappears']::text[],
     array['ያንሳል፣ ይበልጥ ዝርዝር ይሆናል', 'ይሰፋል፣ ዝርዝሩ ያንሳል', 'እንደዚያው ይቀራል', 'ይጠፋል']::text[],
     1, null, '[]'::jsonb, null,
     'Small-scale maps cover the widest areas with the least detail.', 'ትንሽ መለኪያ ካርታዎች በጣም ሰፊ ቦታን በትንሽ ዝርዝር ይሸፍናሉ።'),
    (v_quiz_id, 10, 'choice', false, 'A map of Africa on one page is most likely:', 'የአፍሪካ ካርታ በአንድ ገጽ ላይ ከሆነ በብዛት፦',
     array['Large-scale', 'Medium-scale', 'Small-scale', 'A plan of a building']::text[],
     array['ትልቅ መለኪያ', 'መካከለኛ መለኪያ', 'ትንሽ መለኪያ', 'የሕንጻ ፕላን']::text[],
     2, null, '[]'::jsonb, null,
     'A whole continent needs a big reduction, so the scale is small.', 'አንድ አህጉር ሙሉ ብዙ መቀነስ ስለሚፈልግ መለኪያው ትንሽ ነው።');
end
$migration$;
