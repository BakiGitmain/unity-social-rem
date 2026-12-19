-- Lesson 1.2.2 Uses of Maps
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-2.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.2') then
    raise exception 'Lesson 1.2.2 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.2', '1-2-2', 9, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-2', sort_order = 9, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Uses of Maps', title_am = 'የካርታ ጥቅሞች',
    summary_en = 'What maps are used for: the four basic uses (location, area, distance, direction) and other uses such as showing distribution, surface configuration, comparison and planning.', summary_am = 'ካርታዎች ለምን እንደሚጠቅሙ፦ አራቱ መሠረታዊ ጥቅሞች (አቀማመጥ፣ ስፋት፣ ርቀት፣ አቅጣጫ) እና ሌሎች ጥቅሞች፣ ለምሳሌ ስርጭትን፣ የመሬት ገጽታን፣ ንጽጽርንና ዕቅድን ማሳየት።',
    minutes = 8, main_topics = '[{"title":{"en":"Basic uses (LADD)","am":"መሠረታዊ ጥቅሞች (LADD)"},"points":[{"en":"**Location, Area, Distance, Direction.**","am":"**አቀማመጥ፣ ስፋት፣ ርቀት፣ አቅጣጫ።**"},{"en":"Ethiopia: 3°N–15°N, 33°E–48°E.","am":"ኢትዮጵያ፦ 3°ሰ–15°ሰ፣ 33°ም–48°ም።"}]},{"title":{"en":"Other uses","am":"ሌሎች ጥቅሞች"},"points":[{"en":"Distribution, surface configuration, comparison, planning.","am":"ስርጭት፣ የመሬት ገጽታ፣ ንጽጽር፣ ዕቅድ።"},{"en":"Distance = map distance × scale (10 cm on 1:10,000 = 1 km).","am":"ርቀት = የካርታ ርቀት × መለኪያ (10 ሴ.ሜ በ1:10,000 = 1 ኪ.ሜ)።"}]}]'::jsonb, glossary = '[{"term":{"en":"Relative location","am":"አንጻራዊ አቀማመጥ"},"definition":{"en":"Location described in relation to other places, land masses or water bodies.","am":"ከሌሎች ቦታዎች፣ ከየብስ ወይም ከውኃ አካላት አንጻር የሚገለጽ አቀማመጥ።"}},{"term":{"en":"Absolute location","am":"ፍጹም አቀማመጥ"},"definition":{"en":"Exact location given by latitude and longitude.","am":"በኬክሮስና በኬንትሮስ የሚሰጥ ትክክለኛ አቀማመጥ።"}},{"term":{"en":"Surface configuration","am":"የመሬት ገጽታ"},"definition":{"en":"The heights, depths and shapes of the land, shown on topographic maps.","am":"በመልክዓ ምድር ካርታ የሚታዩ የመሬት ከፍታ፣ ጥልቀትና ቅርጽ።"}},{"term":{"en":"Distribution map","am":"የስርጭት ካርታ"},"definition":{"en":"A map showing where something is found, e.g. population or minerals.","am":"አንድ ነገር የት እንደሚገኝ የሚያሳይ ካርታ፤ ለምሳሌ ሕዝብ ወይም ማዕድናት።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Maps convey information', 'ካርታዎች መረጃ ያስተላልፋሉ', 'map',
     '[{"type":"paragraph","text":{"en":"The map is geography''s most important tool. It can show **very simple** information or **highly detailed** results of a study.","am":"ካርታ የጂኦግራፊ በጣም አስፈላጊ መሣሪያ ነው። **በጣም ቀላል** መረጃን ወይም የአንድን ጥናት **በጣም ዝርዝር** ውጤት ሊያሳይ ይችላል።"}},{"type":"keypoint","variant":"note","title":{"en":"Numbering note","am":"የቁጥር ማስታወሻ"},"text":{"en":"In the remedial module this topic is **Unit 2: Map Reading and Interpretation**. On this site it is section **1.2** (remedial syllabus numbering).","am":"በማካካሻ ሞጁሉ ይህ ርዕስ **ምዕራፍ 2፦ ካርታ ንባብና ትርጓሜ** ነው። በዚህ ድረ ገጽ ክፍል **1.2** ነው (በማካካሻ ሥርዓተ ትምህርቱ ቁጥር)።"}}]'::jsonb),
    (v_lesson_id, 2, 'The four basic uses', 'አራቱ መሠረታዊ ጥቅሞች', 'compass',
     '[{"type":"paragraph","text":{"en":"Maps are basically used to identify:","am":"ካርታዎች በመሠረቱ የሚከተሉትን ለመለየት ያገለግላሉ፦"}},{"type":"points","items":[{"icon":"map-pin","title":{"en":"Location","am":"አቀማመጥ (Location)"},"text":{"en":"Where a place is.","am":"አንድ ቦታ የት እንዳለ።"}},{"icon":"layers","title":{"en":"Area","am":"ስፋት (Area)"},"text":{"en":"How big a place is.","am":"አንድ ቦታ ምን ያህል ሰፊ እንደሆነ።"}},{"icon":"ruler","title":{"en":"Distance","am":"ርቀት (Distance)"},"text":{"en":"How far apart two places are.","am":"ሁለት ቦታዎች ምን ያህል እንደሚራራቁ።"}},{"icon":"compass","title":{"en":"Direction","am":"አቅጣጫ (Direction)"},"text":{"en":"Which way one place is from another.","am":"አንዱ ቦታ ከሌላው በየትኛው አቅጣጫ እንዳለ።"}}]},{"type":"tip","title":{"en":"Memory trick","am":"የማስታወሻ ዘዴ"},"text":{"en":"**LADD** = Location, Area, Distance, Direction.","am":"**LADD** = አቀማመጥ (Location)፣ ስፋት (Area)፣ ርቀት (Distance)፣ አቅጣጫ (Direction)።"}}]'::jsonb),
    (v_lesson_id, 3, 'Location: relative and absolute', 'አቀማመጥ፦ አንጻራዊና ፍጹም', 'globe',
     '[{"type":"points","items":[{"icon":"users","title":{"en":"Relative location","am":"አንጻራዊ አቀማመጥ (Relative location)"},"text":{"en":"Described by neighbours, land masses and water bodies.","am":"በጎረቤቶች፣ በየብስና በውኃ አካላት ይገለጻል።"}},{"icon":"target","title":{"en":"Absolute location","am":"ፍጹም አቀማመጥ (Absolute location)"},"text":{"en":"Described by the grid of latitude and longitude.","am":"በኬክሮስና በኬንትሮስ መረብ ይገለጻል።"}}]},{"type":"table","headers":[{"en":"Limit","am":"ወሰን"},{"en":"Ethiopia","am":"ኢትዮጵያ"}],"rows":[[{"en":"Latitude","am":"ኬክሮስ (Latitude)"},{"en":"3°N – 15°N","am":"3°ሰ – 15°ሰ"}],[{"en":"Longitude","am":"ኬንትሮስ (Longitude)"},{"en":"33°E – 48°E","am":"33°ም – 48°ም"}],[{"en":"West end (≈33°E)","am":"ምዕራባዊ ጫፍ (≈33°ም)"},{"en":"Akobo, Gambela","am":"አኮቦ፣ ጋምቤላ"}],[{"en":"East end (≈48°E)","am":"ምሥራቃዊ ጫፍ (≈48°ም)"},{"en":"Ogaden","am":"ኦጋዴን"}]]}]'::jsonb),
    (v_lesson_id, 4, 'Distance, area and direction', 'ርቀት፣ ስፋትና አቅጣጫ', 'ruler',
     '[{"type":"list","items":[{"en":"**Distance:** measure on the map, then multiply by the scale.","am":"**ርቀት፦** በካርታው ላይ ይለኩ፣ ከዚያ በመለኪያው ያባዙ።"},{"en":"**Area:** length × width on the map, then convert with the scale.","am":"**ስፋት፦** በካርታው ላይ ርዝመት × ወርድ፣ ከዚያ በመለኪያው ይቀይሩ።"},{"en":"**Direction:** find one place by referring to another, e.g. the bearing of Mekele from Addis Ababa.","am":"**አቅጣጫ፦** አንዱን ቦታ በሌላው በመጥቀስ ማግኘት፤ ለምሳሌ መቀሌ ከአዲስ አበባ ያለው አቅጣጫ።"}]},{"type":"worked","title":{"en":"Module example: distance","am":"የሞጁሉ ምሳሌ፦ ርቀት"},"problem":{"en":"10 cm is measured on a map with scale 1 : 10,000. What is the real distance?","am":"መለኪያው 1 : 10,000 በሆነ ካርታ ላይ 10 ሴ.ሜ ተለክቷል። እውነተኛው ርቀት ስንት ነው?"},"steps":[{"text":{"en":"10 cm × 10,000 = 100,000 cm","am":"10 ሴ.ሜ × 10,000 = 100,000 ሴ.ሜ"},"why":{"en":"1 cm on the map stands for 10,000 cm on the ground.","am":"በካርታው 1 ሴ.ሜ በመሬት ላይ 10,000 ሴ.ሜን ይወክላል።"}},{"text":{"en":"100,000 cm ÷ 100,000 = 1 km","am":"100,000 ሴ.ሜ ÷ 100,000 = 1 ኪ.ሜ"},"why":{"en":"1 km = 100,000 cm.","am":"1 ኪ.ሜ = 100,000 ሴ.ሜ።"}}],"answer":{"en":"1 km","am":"1 ኪ.ሜ"}}]'::jsonb),
    (v_lesson_id, 5, 'Other uses of maps', 'ሌሎች የካርታ ጥቅሞች', 'list-checks',
     '[{"type":"points","items":[{"icon":"users","title":{"en":"Show distribution","am":"ስርጭትን ማሳየት"},"text":{"en":"A **distribution map** shows where people, minerals, vegetation or settlements are found.","am":"**የስርጭት ካርታ** ሰዎች፣ ማዕድናት፣ ዕፅዋት ወይም ሰፈራዎች የት እንደሚገኙ።"}},{"icon":"mountain-snow","title":{"en":"Surface configuration","am":"የመሬት ገጽታ (Surface configuration)"},"text":{"en":"Topographic maps show height and depth, e.g. Ras Dashen 4,620 m.","am":"የመልክዓ ምድር ካርታዎች ከፍታና ጥልቀትን ያሳያሉ፤ ለምሳሌ ራስ ዳሸን 4,620 ሜ።"}},{"icon":"scale","title":{"en":"Visual comparison","am":"በዓይን ማነጻጸር"},"text":{"en":"Compare places that are too big to see at once, e.g. landforms of Ethiopia and Kenya.","am":"በአንድ ጊዜ ለማየት በጣም ትላልቅ የሆኑ ቦታዎችን ማነጻጸር፤ ለምሳሌ የኢትዮጵያና የኬንያ የመሬት ቅርጾች።"}},{"icon":"building-2","title":{"en":"Development planning","am":"የልማት ዕቅድ"},"text":{"en":"Planners use maps to see current conditions and plan the future.","am":"ዕቅድ አውጪዎች አሁን ያለውን ሁኔታ ለማየትና ለወደፊት ለማቀድ ካርታ ይጠቀማሉ።"}}]}]'::jsonb),
    (v_lesson_id, 6, 'Watch out in exams', 'በፈተና ተጠንቀቁ', 'target',
     '[{"type":"example","title":{"en":"Height on a flat map","am":"በጠፍጣፋ ካርታ ላይ ከፍታ"},"text":{"en":"A map is **two-dimensional**, so height cannot be seen directly. It must be shown with **symbols, spot heights or contour lines**.","am":"ካርታ **ባለሁለት ገጽታ** ስለሆነ ከፍታ በቀጥታ አይታይም። በ**ምልክቶች፣ በነጥብ ከፍታዎች ወይም በኮንቱር መስመሮች** መታየት አለበት።"}},{"type":"example","title":{"en":"Ras Dashen","am":"ራስ ዳሸን"},"text":{"en":"Ras Dashen (4,620 m) is the **highest peak of Ethiopia**: a common example of surface configuration.","am":"ራስ ዳሸን (4,620 ሜ) **የኢትዮጵያ ከፍተኛው ጫፍ** ነው፤ የመሬት ገጽታ የተለመደ ምሳሌ ነው።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Uses of Maps', 'ፈተና፦ የካርታ ጥቅሞች', '10 questions, most in national-exam style.', '10 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which is NOT one of the four basic uses of a map?', 'ከአራቱ መሠረታዊ የካርታ ጥቅሞች ውስጥ ያልሆነው የትኛው ነው?',
     array['Showing location', 'Measuring distance', 'Measuring air temperature', 'Finding direction']::text[],
     array['አቀማመጥ ማሳየት', 'ርቀት መለካት', 'የአየር ሙቀት መለካት', 'አቅጣጫ ማግኘት']::text[],
     2, null, '[]'::jsonb, null,
     'The basic uses are location, area, distance and direction. Temperature is measured with a thermometer.', 'መሠረታዊ ጥቅሞቹ አቀማመጥ፣ ስፋት፣ ርቀትና አቅጣጫ ናቸው። ሙቀት በቴርሞሜትር ይለካል።'),
    (v_quiz_id, 2, 'choice', false, 'The absolute location of Ethiopia is:', 'የኢትዮጵያ ፍጹም አቀማመጥ፦',
     array['3°N–15°N and 33°E–48°E', '3°S–15°S and 33°W–48°W', '15°N–33°N and 3°E–48°E', 'Between Kenya and Sudan']::text[],
     array['3°ሰ–15°ሰ እና 33°ም–48°ም', '3°ደ–15°ደ እና 33°ም(W)–48°ም(W)', '15°ሰ–33°ሰ እና 3°ም–48°ም', 'በኬንያና በሱዳን መካከል']::text[],
     0, null, '[]'::jsonb, null,
     'Absolute location uses latitude and longitude: 3°N–15°N, 33°E–48°E. "Between Kenya and Sudan" is relative location.', 'ፍጹም አቀማመጥ ኬክሮስና ኬንትሮስ ይጠቀማል። «በኬንያና በሱዳን መካከል» አንጻራዊ አቀማመጥ ነው።'),
    (v_quiz_id, 3, 'choice', false, 'Describing Ethiopia by its neighbouring countries is an example of:', 'ኢትዮጵያን በጎረቤት አገሮቿ መግለጽ የምን ምሳሌ ነው?',
     array['Absolute location', 'Relative location', 'Astronomical location', 'Area']::text[],
     array['ፍጹም አቀማመጥ', 'አንጻራዊ አቀማመጥ', 'ሥነ ፈለካዊ አቀማመጥ', 'ስፋት']::text[],
     1, null, '[]'::jsonb, null,
     'Relative location uses neighbours, land masses and water bodies.', 'አንጻራዊ አቀማመጥ ጎረቤቶችን፣ የብስንና የውኃ አካላትን ይጠቀማል።'),
    (v_quiz_id, 4, 'choice', true, '10 cm is measured on a map of scale 1:10,000. The real distance is:', 'መለኪያው 1:10,000 በሆነ ካርታ ላይ 10 ሴ.ሜ ተለክቷል። እውነተኛው ርቀት፦',
     array['100 m', '1 km', '10 km', '100 km']::text[],
     array['100 ሜ', '1 ኪ.ሜ', '10 ኪ.ሜ', '100 ኪ.ሜ']::text[],
     1, null, '[]'::jsonb, null,
     '10 × 10,000 = 100,000 cm = 1 km.', '10 × 10,000 = 100,000 ሴ.ሜ = 1 ኪ.ሜ።'),
    (v_quiz_id, 5, 'choice', false, 'Maps that show heights and depths of valleys, plains and mountains are:', 'የሸለቆዎችን፣ የሜዳዎችንና የተራሮችን ከፍታና ጥልቀት የሚያሳዩ ካርታዎች፦',
     array['Topographic maps', 'Population maps', 'Political maps', 'Road maps']::text[],
     array['የመልክዓ ምድር (Topographic) ካርታዎች', 'የሕዝብ ካርታዎች', 'የፖለቲካ ካርታዎች', 'የመንገድ ካርታዎች']::text[],
     0, null, '[]'::jsonb, null,
     'Topographic maps show surface configuration.', 'የመልክዓ ምድር ካርታዎች የመሬት ገጽታን ያሳያሉ።'),
    (v_quiz_id, 6, 'choice', false, 'Why can''t height be seen directly on a map?', 'ከፍታ በካርታ ላይ በቀጥታ የማይታየው ለምንድን ነው?',
     array['Maps are two-dimensional', 'Maps are too small', 'Maps have no scale', 'Height is not important']::text[],
     array['ካርታዎች ባለሁለት ገጽታ ናቸው', 'ካርታዎች በጣም ትንሽ ናቸው', 'ካርታዎች መለኪያ የላቸውም', 'ከፍታ አስፈላጊ አይደለም']::text[],
     0, null, '[]'::jsonb, null,
     'A flat map has only length and width, so height must be shown by symbols or contours.', 'ጠፍጣፋ ካርታ ርዝመትና ወርድ ብቻ ስላለው ከፍታ በምልክቶች ወይም በኮንቱር መታየት አለበት።'),
    (v_quiz_id, 7, 'choice', false, 'The highest peak of Ethiopia is:', 'የኢትዮጵያ ከፍተኛው ጫፍ፦',
     array['Mount Batu', 'Ras Dashen (4,620 m)', 'Mount Guna', 'Mount Zuquala']::text[],
     array['ባቱ ተራራ', 'ራስ ዳሸን (4,620 ሜ)', 'ጉና ተራራ', 'ዝቋላ ተራራ']::text[],
     1, null, '[]'::jsonb, null,
     'Ras Dashen in the Semien Mountains, 4,620 m.', 'በሰሜን ተራሮች የሚገኘው ራስ ዳሸን፣ 4,620 ሜ።'),
    (v_quiz_id, 8, 'choice', false, 'A planner uses a map to decide where to build new schools. This is the use of maps for:', 'አንድ ዕቅድ አውጪ አዳዲስ ትምህርት ቤቶች የት እንደሚገነቡ ለመወሰን ካርታ ይጠቀማል። ይህ የካርታ ጥቅም፦',
     array['Visual comparison', 'Development planning', 'Surface configuration', 'Direction']::text[],
     array['በዓይን ማነጻጸር', 'የልማት ዕቅድ', 'የመሬት ገጽታ', 'አቅጣጫ']::text[],
     1, null, '[]'::jsonb, null,
     'Maps show current conditions and trends, which planners need.', 'ካርታዎች ዕቅድ አውጪዎች የሚያስፈልጋቸውን ወቅታዊ ሁኔታና አዝማሚያ ያሳያሉ።'),
    (v_quiz_id, 9, 'choice', false, 'Comparing the landforms of Ethiopia and Kenya with a map is an example of:', 'የኢትዮጵያንና የኬንያን የመሬት ቅርጾች በካርታ ማነጻጸር የምን ምሳሌ ነው?',
     array['Visual comparison', 'Absolute location', 'Measuring area', 'Bearing']::text[],
     array['በዓይን ማነጻጸር', 'ፍጹም አቀማመጥ', 'ስፋት መለካት', 'አቅጣጫ መለኪያ']::text[],
     0, null, '[]'::jsonb, null,
     'Places too big to see at once can be compared on maps.', 'በአንድ ጊዜ ለማየት በጣም ትላልቅ ቦታዎች በካርታ ሊነጻጸሩ ይችላሉ።'),
    (v_quiz_id, 10, 'choice', false, 'Finding where Mekele lies from Addis Ababa is the use of a map for:', 'መቀሌ ከአዲስ አበባ የት እንዳለ ማግኘት የካርታ ምን ጥቅም ነው?',
     array['Area', 'Direction', 'Distribution', 'Planning']::text[],
     array['ስፋት', 'አቅጣጫ', 'ስርጭት', 'ዕቅድ']::text[],
     1, null, '[]'::jsonb, null,
     'Direction is found by referring to another place.', 'አቅጣጫ ሌላ ቦታን በመጥቀስ ይገኛል።');
end
$migration$;
