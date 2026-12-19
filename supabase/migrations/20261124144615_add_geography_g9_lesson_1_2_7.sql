-- Lesson 1.2.7 Contour Lines: Properties, Types and Heights
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-7.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.7') then
    raise exception 'Lesson 1.2.7 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.7', '1-2-7', 14, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-7', sort_order = 14, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Contour Lines: Properties, Types and Heights', title_am = 'የኮንቱር መስመሮች፦ ባሕርያት፣ ዓይነቶችና ከፍታዎች',
    summary_en = 'What contour lines are, their exam-list properties, index/intermediate/supplementary contours, spot heights vs trigonometrical points vs benchmarks, and finding a point''s height by interpolation.', summary_am = 'የኮንቱር መስመሮች ምን እንደሆኑ፣ የፈተና ዝርዝር ባሕርያቶቻቸው፣ ዋና/መካከለኛ/ተጨማሪ ኮንቱሮች፣ የነጥብ ከፍታ፣ ትሪጎኖሜትሪካል ነጥብና ቤንችማርክ፣ እና የአንድን ነጥብ ከፍታ በኢንተርፖሌሽን ማግኘት።',
    minutes = 12, main_topics = '[{"title":{"en":"Properties","am":"ባሕርያት"},"points":[{"en":"Imaginary; equal height; fixed V.I.","am":"ምናባዊ፤ እኩል ከፍታ፤ ቋሚ ክፍተት።"},{"en":"Never cross (except cliff/waterfall), never branch.","am":"አይቋረጡም (ከገደል/ፏፏቴ በስተቀር)፣ አይከፋፈሉም።"},{"en":"Numbered toward higher ground; close = steep.","am":"ወደ ከፍታ ይቆጠራሉ፤ የተቀራረቡ = ገደላማ።"}]},{"title":{"en":"Types & heights","am":"ዓይነቶችና ከፍታዎች"},"points":[{"en":"Index (thick), intermediate (thin), supplementary (dashed).","am":"ዋና (ወፍራም)፣ መካከለኛ (ቀጭን)፣ ተጨማሪ (የተቆራረጠ)።"},{"en":"Trig point = map AND field; spot height = map only; benchmark = walls/bridges.","am":"ትሪግ ነጥብ = ካርታና መስክ፤ የነጥብ ከፍታ = ካርታ ብቻ፤ ቤንችማርክ = ግድግዳ/ድልድይ።"},{"en":"Interpolation: lower + (d₁/D) × V.I. (754.55 m).","am":"ኢንተርፖሌሽን፦ ዝቅተኛ + (d₁/D) × V.I. (754.55 ሜ)።"}]}]'::jsonb, glossary = '[{"term":{"en":"Contour line","am":"የኮንቱር መስመር"},"definition":{"en":"An imaginary line joining points of equal elevation above sea level.","am":"ከባሕር ጠለል በላይ እኩል ከፍታ ያላቸውን ነጥቦች የሚያገናኝ ምናባዊ መስመር።"}},{"term":{"en":"Vertical interval","am":"ቋሚ ክፍተት"},"definition":{"en":"The height difference between two neighbouring contour lines.","am":"በሁለት ተከታታይ የኮንቱር መስመሮች መካከል ያለው የከፍታ ልዩነት።"}},{"term":{"en":"Index","am":"ዋና ኮንቱር"},"definition":{"en":"A thick, labelled contour line (every 5th or 10th) for quick reading.","am":"ለፈጣን ንባብ የሚያገለግል ወፍራም፣ ቁጥር ያለው የኮንቱር መስመር (እያንዳንዱ 5ኛ ወይም 10ኛ)።"}},{"term":{"en":"Supplementary","am":"ተጨማሪ ኮንቱር"},"definition":{"en":"A dashed contour showing small height changes on flat ground.","am":"በጠፍጣፋ መሬት ላይ ትንሽ የከፍታ ለውጥ የሚያሳይ የተቆራረጠ ኮንቱር።"}},{"term":{"en":"Spot height","am":"የነጥብ ከፍታ"},"definition":{"en":"A dot with a height number; exists only on the map.","am":"ቁጥር ያለው ነጥብ፤ በካርታ ላይ ብቻ ይገኛል።"}},{"term":{"en":"Trigonometrical point","am":"ትሪጎኖሜትሪካል ነጥብ"},"definition":{"en":"A surveyed height marked by a triangle on the map and a pillar in the field.","am":"በካርታ ላይ በሦስት ማዕዘን፣ በመስክ ደግሞ በምሰሶ የሚታይ የተቀየሰ ከፍታ።"}},{"term":{"en":"Benchmark","am":"ቤንችማርክ"},"definition":{"en":"A precise height marked on walls or bridges along roads and railways.","am":"በመንገድና በባቡር ሐዲድ አጠገብ በግድግዳ ወይም በድልድይ ላይ የሚታይ ትክክለኛ ከፍታ።"}},{"term":{"en":"interpolation","am":"ኢንተርፖሌሽን"},"definition":{"en":"Finding the height of a point between two contours.","am":"በሁለት ኮንቱሮች መካከል ያለን ነጥብ ከፍታ ማግኘት።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[{"id":"p1","question":{"en":"Explain briefly the difference between a spot height and a trigonometrical point.","am":"በነጥብ ከፍታና በትሪጎኖሜትሪካል ነጥብ መካከል ያለውን ልዩነት በአጭሩ አብራሩ።"},"tip":{"en":"Ask: where does each one exist, and what symbol does it use?","am":"ጠይቁ፦ እያንዳንዱ የት ይገኛል፣ ምን ምልክትስ ይጠቀማል?"},"hints":[{"en":"One of them has a concrete pillar.","am":"አንዱ የኮንክሪት ምሰሶ አለው።"}],"answers":[],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Spot height: a dot with a number; exists only on the map.","am":"የነጥብ ከፍታ፦ ቁጥር ያለው ነጥብ፤ በካርታ ላይ ብቻ።"}},{"text":{"en":"Trigonometrical point: a triangle with a dot on the map AND a concrete pillar in the field, usually on hilltops.","am":"ትሪጎኖሜትሪካል ነጥብ፦ በካርታ ላይ ነጥብ ያለው ሦስት ማዕዘን እና በመስክ የኮንክሪት ምሰሶ፣ አብዛኛውን ጊዜ በኮረብታ ጫፍ።"}}],"answer":{"en":"Spot heights exist only on maps; trigonometrical points exist on the map and in the field.","am":"የነጥብ ከፍታዎች በካርታ ላይ ብቻ፤ ትሪጎኖሜትሪካል ነጥቦች በካርታና በመስክ ይገኛሉ።"}}}]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'What is a contour line?', 'የኮንቱር መስመር ምንድን ነው?', 'waves',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Contour line","am":"የኮንቱር መስመር (Contour line)"},"text":{"en":"A **contour line** is an **imaginary line** on a map joining points of **equal elevation** above sea level. Also called an **isohypse**.","am":"**የኮንቱር መስመር** ከባሕር ጠለል በላይ **እኩል ከፍታ** ያላቸውን ነጥቦች በካርታ ላይ የሚያገናኝ **ምናባዊ መስመር** ነው። **ኢሶሃይፕስ (Isohypse)** ተብሎም ይጠራል።"}},{"type":"paragraph","text":{"en":"Contours do not exist on the ground. The **only contour you can see in the field is the coastline (sea level)**.","am":"ኮንቱሮች በመሬት ላይ የሉም። **በመስክ ላይ የሚታየው ብቸኛው ኮንቱር የባሕር ዳርቻ (የባሕር ጠለል) ነው።**"}},{"type":"keypoint","variant":"definition","title":{"en":"Vertical interval (V.I.)","am":"ቋሚ ክፍተት (Vertical interval)"},"text":{"en":"The **vertical interval** (contour interval) is the height difference between two neighbouring contour lines, e.g. 50 m.","am":"**ቋሚ ክፍተት** (የኮንቱር ክፍተት) በሁለት ተከታታይ የኮንቱር መስመሮች መካከል ያለው የከፍታ ልዩነት ነው፤ ለምሳሌ 50 ሜ።"}}]'::jsonb),
    (v_lesson_id, 2, 'Properties of contour lines', 'የኮንቱር መስመሮች ባሕርያት', 'list-checks',
     '[{"type":"list","items":[{"en":"Every point on one line has the **same elevation**.","am":"በአንድ መስመር ላይ ያለ እያንዳንዱ ነጥብ **ተመሳሳይ ከፍታ** አለው።"},{"en":"Drawn at a **fixed vertical interval**.","am":"በ**ቋሚ ቋሚ-ክፍተት** ይሳላሉ።"},{"en":"**Never cross or merge**, except at a **cliff, waterfall or overhanging cliff**.","am":"ከ**ገደል፣ ፏፏቴ ወይም ተንጠልጣይ ገደል** በስተቀር **አይቋረጡም፣ አይዋሀዱም**።"},{"en":"**Never branch** (branching lines are rivers or roads).","am":"**አይከፋፈሉም** (የሚከፋፈሉ መስመሮች ወንዞች ወይም መንገዶች ናቸው)።"},{"en":"**Numbered toward higher ground.**","am":"**ወደ ከፍታ አቅጣጫ ይቆጠራሉ።**"},{"en":"**Close = steep, wide = gentle**; closed loops = hill or depression; V-shape = valley.","am":"**የተቀራረቡ = ገደላማ፣ የተራራቁ = ለስላሳ**፤ የተዘጉ ቀለበቶች = ኮረብታ ወይም ጉድጓድ፤ V ቅርጽ = ሸለቆ።"}]},{"type":"tip","title":{"en":"Exam pattern","am":"የፈተና ስልት"},"text":{"en":"\"Which is NOT a property?\" The wrong option usually says they **cross**, **branch** or are **real lines**.","am":"«ባሕርይ ያልሆነው የትኛው ነው?» የተሳሳተው አማራጭ አብዛኛውን ጊዜ **ይቋረጣሉ**፣ **ይከፋፈላሉ** ወይም **እውነተኛ መስመሮች ናቸው** ይላል።"}}]'::jsonb),
    (v_lesson_id, 3, 'Types of contour lines', 'የኮንቱር መስመሮች ዓይነቶች', 'layers',
     '[{"type":"table","headers":[{"en":"Type","am":"ዓይነት"},{"en":"Looks like","am":"መልኩ"},{"en":"Purpose","am":"ዓላማ"}],"rows":[[{"en":"Index","am":"ዋና (Index)"},{"en":"Thick, labelled (every 5th or 10th line)","am":"ወፍራም፣ ቁጥር ያለው (እያንዳንዱ 5ኛ ወይም 10ኛ መስመር)"},{"en":"Quick reading of heights","am":"ከፍታን በፍጥነት ማንበብ"}],[{"en":"Intermediate (regular)","am":"መካከለኛ (Intermediate)"},{"en":"Thin, between index lines","am":"ቀጭን፣ በዋና መስመሮች መካከል"},{"en":"The normal lines in between","am":"በመካከል ያሉ መደበኛ መስመሮች"}],[{"en":"Supplementary","am":"ተጨማሪ (Supplementary)"},{"en":"Dashed","am":"የተቆራረጠ"},{"en":"Small changes of height on flat ground (half the interval)","am":"በጠፍጣፋ መሬት ላይ ትንሽ የከፍታ ለውጥ (የክፍተቱ ግማሽ)"}]]},{"type":"keypoint","variant":"note","title":{"en":"Notes correction","am":"የማስታወሻ እርማት"},"text":{"en":"The notes say \"index shows levelled contour lines\" and \"intermediate shows low elevated ground\": both are wrong. Use the table above.","am":"ማስታወሻው «index የተስተካከሉ ኮንቱሮችን ያሳያል» እና «intermediate ዝቅተኛ ከፍታን ያሳያል» ይላል፤ ሁለቱም ስሕተት ናቸው። ከላይ ያለውን ሰንጠረዥ ተጠቀሙ።"}}]'::jsonb),
    (v_lesson_id, 4, 'Spot height, trig point, benchmark', 'የነጥብ ከፍታ፣ ትሪግ ነጥብ፣ ቤንችማርክ', 'map-pin',
     '[{"type":"paragraph","text":{"en":"Contours do not give the exact height of peaks, towns or roads. These methods do:","am":"ኮንቱሮች የጫፎችን፣ የከተሞችን ወይም የመንገዶችን ትክክለኛ ከፍታ አይሰጡም። እነዚህ ዘዴዎች ይሰጣሉ፦"}},{"type":"table","headers":[{"en":"Method","am":"ዘዴ"},{"en":"Symbol","am":"ምልክት"},{"en":"Where it exists","am":"የት ይገኛል"}],"rows":[[{"en":"Spot height","am":"የነጥብ ከፍታ (Spot height)"},{"en":"Dot + number (• 840)","am":"ነጥብ + ቁጥር (• 840)"},{"en":"Only on the map","am":"በካርታ ላይ ብቻ"}],[{"en":"Trigonometrical point","am":"ትሪጎኖሜትሪካል ነጥብ"},{"en":"Triangle with a dot (△ 1125)","am":"ነጥብ ያለው ሦስት ማዕዘን (△ 1125)"},{"en":"On the map AND in the field (concrete pillar on hilltops)","am":"በካርታ ላይና በመስክ (በኮረብታ ጫፍ ላይ የኮንክሪት ምሰሶ)"}],[{"en":"Benchmark","am":"ቤንችማርክ (Benchmark)"},{"en":"BM + height (BM 652)","am":"BM + ከፍታ (BM 652)"},{"en":"On walls, bridges, along roads and railways","am":"በግድግዳዎች፣ በድልድዮች፣ በመንገድና በባቡር ሐዲድ አጠገብ"}]]},{"type":"tip","title":{"en":"Exam key","am":"የፈተና ቁልፍ"},"text":{"en":"\"Exists both on the map AND in the field\" → **trigonometrical point**.","am":"«በካርታ ላይና በመስክ ሁለቱም ይገኛል» → **ትሪጎኖሜትሪካል ነጥብ**።"}}]'::jsonb),
    (v_lesson_id, 5, 'Interpolation: the height of a point', 'ኢንተርፖሌሽን፦ የአንድ ነጥብ ከፍታ', 'ruler',
     '[{"type":"paragraph","text":{"en":"If a point lies **between two contours**, find its height by **interpolation**: height = lower contour + (d₁ ÷ D) × V.I.","am":"አንድ ነጥብ **በሁለት ኮንቱሮች መካከል** ከሆነ ከፍታውን በ**ኢንተርፖሌሽን** ፈልጉ፦ ከፍታ = ዝቅተኛው ኮንቱር + (d₁ ÷ D) × V.I."}},{"type":"worked","title":{"en":"Module example: point A","am":"የሞጁሉ ምሳሌ፦ ነጥብ A"},"problem":{"en":"Point A lies between the 700 m and 800 m contours. The line through A is 11 mm long; A is 6 mm from the 700 m line and 5 mm from the 800 m line. Find A''s height.","am":"ነጥብ A በ700 ሜ እና በ800 ሜ ኮንቱሮች መካከል ነው። በA በኩል ያለው መስመር 11 ሚ.ሜ ነው፤ A ከ700 ሜ መስመር 6 ሚ.ሜ፣ ከ800 ሜ መስመር 5 ሚ.ሜ ይርቃል። የAን ከፍታ ፈልጉ።"},"steps":[{"text":{"en":"V.I. = 800 − 700 = 100 m","am":"V.I. = 800 − 700 = 100 ሜ"},"why":{"en":"The two contours are 100 m apart in height.","am":"ሁለቱ ኮንቱሮች በከፍታ 100 ሜ ይራራቃሉ።"}},{"text":{"en":"Fraction of the way up: d₁ ÷ D = 6 ÷ 11","am":"ከታች ምን ያህል እንደወጣ፦ d₁ ÷ D = 6 ÷ 11"},"why":{"en":"A is 6 of the 11 mm above the lower line.","am":"A ከታችኛው መስመር ከ11 ሚ.ሜ ውስጥ 6 ሚ.ሜ ላይ ነው።"}},{"text":{"en":"Height gained = (6 ÷ 11) × 100 = 54.55 m","am":"የተጨመረ ከፍታ = (6 ÷ 11) × 100 = 54.55 ሜ"},"why":{"en":"The same fraction of the 100 m interval.","am":"ከ100 ሜ ክፍተቱ ያው ክፍልፋይ።"}},{"text":{"en":"Height = 700 + 54.55 = 754.55 m","am":"ከፍታ = 700 + 54.55 = 754.55 ሜ"},"why":{"en":"Add to the lower contour. Check: 800 − (5/11) × 100 = 754.55 m.","am":"ለዝቅተኛው ኮንቱር ደምሩ። ማረጋገጫ፦ 800 − (5/11) × 100 = 754.55 ሜ።"}}],"answer":{"en":"754.55 m","am":"754.55 ሜ"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Contour Lines', 'ፈተና፦ የኮንቱር መስመሮች', '11 questions, most in national-exam style.', '11 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which is NOT a property of contour lines?', 'የኮንቱር መስመሮች ባሕርይ ያልሆነው የትኛው ነው?',
     array['They join points of equal height', 'They often branch like rivers', 'They are drawn at a fixed interval', 'They are imaginary lines']::text[],
     array['እኩል ከፍታ ያላቸውን ነጥቦች ያገናኛሉ', 'እንደ ወንዝ ብዙ ጊዜ ይከፋፈላሉ', 'በቋሚ ክፍተት ይሳላሉ', 'ምናባዊ መስመሮች ናቸው']::text[],
     1, null, '[]'::jsonb, null,
     'Contour lines never branch; branching lines are rivers or roads.', 'የኮንቱር መስመሮች አይከፋፈሉም፤ የሚከፋፈሉ መስመሮች ወንዞች ወይም መንገዶች ናቸው።'),
    (v_quiz_id, 2, 'choice', false, 'Contour lines may cross or merge only at:', 'የኮንቱር መስመሮች ሊቋረጡ ወይም ሊዋሀዱ የሚችሉት በ፦',
     array['A plain', 'A valley', 'A cliff, waterfall or overhanging cliff', 'A river mouth']::text[],
     array['ሜዳ', 'ሸለቆ', 'ገደል፣ ፏፏቴ ወይም ተንጠልጣይ ገደል', 'የወንዝ አፍ']::text[],
     2, null, '[]'::jsonb, null,
     'Lines run together at vertical cliffs; they cross only at an overhanging cliff.', 'መስመሮች በቋሚ ገደሎች ይቀላቀላሉ፤ የሚቋረጡት በተንጠልጣይ ገደል ብቻ ነው።'),
    (v_quiz_id, 3, 'choice', false, 'The only contour line that exists both on the map and in the field is:', 'በካርታ ላይና በመስክ ሁለቱም የሚገኘው ብቸኛው የኮንቱር መስመር፦',
     array['The 100 m contour', 'The sea level (coastline)', 'The index contour', 'The highest contour']::text[],
     array['የ100 ሜ ኮንቱር', 'የባሕር ጠለል (የባሕር ዳርቻ)', 'ዋናው ኮንቱር', 'ከፍተኛው ኮንቱር']::text[],
     1, null, '[]'::jsonb, null,
     'The shoreline is a real contour at 0 m.', 'የባሕር ዳርቻ በ0 ሜ ላይ ያለ እውነተኛ ኮንቱር ነው።'),
    (v_quiz_id, 4, 'choice', false, 'Contour lines are numbered:', 'የኮንቱር መስመሮች የሚቆጠሩት፦',
     array['Toward lower ground', 'Toward higher ground', 'From west to east', 'Randomly']::text[],
     array['ወደ ዝቅታ', 'ወደ ከፍታ', 'ከምዕራብ ወደ ምሥራቅ', 'በዘፈቀደ']::text[],
     1, null, '[]'::jsonb, null,
     'Numbers increase toward higher ground.', 'ቁጥሮች ወደ ከፍታ ይጨምራሉ።'),
    (v_quiz_id, 5, 'choice', false, 'Thick, labelled contour lines printed every 5th or 10th line are:', 'በየ5ኛው ወይም 10ኛው የሚታተሙ ወፍራምና ቁጥር ያላቸው የኮንቱር መስመሮች፦',
     array['Index contours', 'Intermediate contours', 'Supplementary contours', 'Formlines']::text[],
     array['ዋና ኮንቱሮች', 'መካከለኛ ኮንቱሮች', 'ተጨማሪ ኮንቱሮች', 'ፎርምላይኖች']::text[],
     0, null, '[]'::jsonb, null,
     'Index contours make reading heights quick.', 'ዋና ኮንቱሮች ከፍታን በፍጥነት ለማንበብ ያስችላሉ።'),
    (v_quiz_id, 6, 'choice', false, 'Dashed contours that show small height changes on flat ground are:', 'በጠፍጣፋ መሬት ላይ ትንሽ የከፍታ ለውጥ የሚያሳዩ የተቆራረጡ ኮንቱሮች፦',
     array['Index', 'Intermediate', 'Supplementary', 'Isobars']::text[],
     array['ዋና', 'መካከለኛ', 'ተጨማሪ', 'ኢሶባሮች']::text[],
     2, null, '[]'::jsonb, null,
     'Supplementary contours, usually at half the interval.', 'ተጨማሪ ኮንቱሮች፤ አብዛኛውን ጊዜ በክፍተቱ ግማሽ።'),
    (v_quiz_id, 7, 'choice', false, 'Which height mark exists both on the map AND in the field?', 'በካርታ ላይና በመስክ ሁለቱም የሚገኘው የከፍታ ምልክት፦',
     array['Spot height', 'Trigonometrical point', 'Formline', 'Layer tint']::text[],
     array['የነጥብ ከፍታ', 'ትሪጎኖሜትሪካል ነጥብ', 'ፎርምላይን', 'የቀለም ንብርብር']::text[],
     1, null, '[]'::jsonb, null,
     'Trig points are concrete pillars in the field and triangles on the map. Spot heights exist only on maps.', 'ትሪግ ነጥቦች በመስክ የኮንክሪት ምሰሶዎች፣ በካርታ ሦስት ማዕዘኖች ናቸው። የነጥብ ከፍታዎች በካርታ ላይ ብቻ ይገኛሉ።'),
    (v_quiz_id, 8, 'choice', false, 'Precise heights marked on walls and bridges along roads are:', 'በመንገድ አጠገብ በግድግዳና በድልድይ ላይ የሚታዩ ትክክለኛ ከፍታዎች፦',
     array['Benchmarks', 'Spot heights', 'Hachures', 'Index contours']::text[],
     array['ቤንችማርኮች', 'የነጥብ ከፍታዎች', 'ሃቹሮች', 'ዋና ኮንቱሮች']::text[],
     0, null, '[]'::jsonb, null,
     'Benchmarks are useful to road engineers.', 'ቤንችማርኮች ለመንገድ መሐንዲሶች ጠቃሚ ናቸው።'),
    (v_quiz_id, 9, 'choice', true, 'Point A is 6 mm from the 700 m contour and 5 mm from the 800 m contour. Its height is about:', 'ነጥብ A ከ700 ሜ ኮንቱር 6 ሚ.ሜ፣ ከ800 ሜ ኮንቱር 5 ሚ.ሜ ይርቃል። ከፍታው በግምት፦',
     array['745.45 m', '750 m', '754.55 m', '760 m']::text[],
     array['745.45 ሜ', '750 ሜ', '754.55 ሜ', '760 ሜ']::text[],
     2, null, '[]'::jsonb, null,
     '700 + (6/11) × 100 = 754.55 m. 745.45 is the trap of using 5 instead of 6.', '700 + (6/11) × 100 = 754.55 ሜ። 745.45 ከ6 ይልቅ 5ን የመጠቀም ወጥመድ ነው።'),
    (v_quiz_id, 10, 'choice', false, 'The height difference between two neighbouring contours is the:', 'በሁለት ተከታታይ ኮንቱሮች መካከል ያለው የከፍታ ልዩነት፦',
     array['Gradient', 'Vertical interval', 'Scale', 'Bearing']::text[],
     array['ዝንባሌ', 'ቋሚ ክፍተት', 'መለኪያ', 'አቅጣጫ መለኪያ']::text[],
     1, null, '[]'::jsonb, null,
     'Vertical interval (contour interval).', 'ቋሚ ክፍተት (የኮንቱር ክፍተት)።'),
    (v_quiz_id, 11, 'choice', false, 'Contour lines are also called:', 'የኮንቱር መስመሮች ሌላ ስም፦',
     array['Isohypses', 'Isobars', 'Isotherms', 'Isohyets']::text[],
     array['ኢሶሃይፕስ', 'ኢሶባሮች', 'ኢሶተርሞች', 'ኢሶሃይቶች']::text[],
     0, null, '[]'::jsonb, null,
     'Isohypse = line of equal height. Isobars = pressure, isotherms = temperature, isohyets = rainfall.', 'ኢሶሃይፕስ = የእኩል ከፍታ መስመር። ኢሶባር = ግፊት፣ ኢሶተርም = ሙቀት፣ ኢሶሃይት = ዝናብ።');
end
$migration$;
