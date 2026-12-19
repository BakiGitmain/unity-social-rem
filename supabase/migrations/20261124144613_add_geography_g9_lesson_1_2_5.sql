-- Lesson 1.2.5 Scale and Measurement on Maps
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-5.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.5') then
    raise exception 'Lesson 1.2.5 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.5', '1-2-5', 12, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-5', sort_order = 12, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Scale and Measurement on Maps', title_am = 'መለኪያና በካርታ ላይ መለካት',
    summary_en = 'Linear and areal scale, finding a scale from a known distance or from latitude, measuring distance and area, bearings, and enlarging or reducing a scale. Ahead of class: built from the module.', summary_am = 'ቀጥተኛና የስፋት መለኪያ፣ ከታወቀ ርቀት ወይም ከኬክሮስ መለኪያ ማግኘት፣ ርቀትና ስፋት መለካት፣ አቅጣጫ መለኪያ፣ እና መለኪያን ማስፋትና ማሳነስ። ከክፍሉ ቀድሞ፦ ከሞጁሉ የተዘጋጀ።',
    minutes = 12, main_topics = '[{"title":{"en":"Scale","am":"መለኪያ"},"points":[{"en":"Areal scale = (linear)²: 1 cm:6 km → 1 cm²:36 km².","am":"የስፋት መለኪያ = (ቀጥተኛ)²፦ 1 ሴ.ሜ:6 ኪ.ሜ → 1 ሴ.ሜ²:36 ኪ.ሜ²።"},{"en":"1° latitude ≈ 111 km.","am":"1° ኬክሮስ ≈ 111 ኪ.ሜ።"},{"en":"Enlarge → divide the denominator (1:400,000 × 4 → 1:100,000).","am":"ማስፋት → ተከፋዩን አካፍሉ (1:400,000 × 4 → 1:100,000)።"}]},{"title":{"en":"Measuring","am":"መለካት"},"points":[{"en":"Distance = map distance × scale.","am":"ርቀት = የካርታ ርቀት × መለኪያ።"},{"en":"Area: convert each side, then multiply (32 km² example).","am":"ስፋት፦ እያንዳንዱን ጎን ቀይሩ፣ ከዚያ አባዙ (የ32 ኪ.ሜ² ምሳሌ)።"},{"en":"Bearing: clockwise from north; 135° = SE.","am":"አቅጣጫ መለኪያ፦ ከሰሜን በሰዓት አቅጣጫ፤ 135° = ደ.ም።"}]}]'::jsonb, glossary = '[{"term":{"en":"Linear scale","am":"ቀጥተኛ መለኪያ"},"definition":{"en":"The ratio of map distance to ground distance.","am":"የካርታ ርቀት ለመሬት ርቀት ያለው ጥምርታ።"}},{"term":{"en":"Areal scale","am":"የስፋት መለኪያ"},"definition":{"en":"The ratio of map area to ground area; the square of the linear scale.","am":"የካርታ ስፋት ለመሬት ስፋት ያለው ጥምርታ፤ የቀጥተኛ መለኪያው ካሬ።"}},{"term":{"en":"bearing","am":"አቅጣጫ መለኪያ"},"definition":{"en":"Direction measured in degrees clockwise from north.","am":"ከሰሜን በሰዓት አቅጣጫ በዲግሪ የሚለካ አቅጣጫ።"}},{"term":{"en":"grid-square method","am":"የፍርግርግ ካሬ ዘዴ"},"definition":{"en":"Measuring an irregular area by counting the grid squares it covers.","am":"ያልተስተካከለ ስፋትን የሚሸፍናቸውን የፍርግርግ ካሬዎች በመቁጠር መለካት።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Linear and areal scale', 'ቀጥተኛና የስፋት መለኪያ', 'ruler',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Map scale","am":"የካርታ መለኪያ (Map scale)"},"text":{"en":"**Scale** = map distance : ground distance.","am":"**መለኪያ** = የካርታ ርቀት : የመሬት ርቀት።"}},{"type":"points","items":[{"icon":"ruler","title":{"en":"Linear scale","am":"ቀጥተኛ መለኪያ (Linear scale)"},"text":{"en":"Map distance to ground distance. Most common.","am":"የካርታ ርቀት ለመሬት ርቀት። በጣም የተለመደ።"}},{"icon":"layers","title":{"en":"Areal scale","am":"የስፋት መለኪያ (Areal scale)"},"text":{"en":"Map area to ground area = (linear scale)².","am":"የካርታ ስፋት ለመሬት ስፋት = (ቀጥተኛ መለኪያ)²።"}}]},{"type":"example","title":{"en":"Square it","am":"አራቡት"},"text":{"en":"Linear 1 cm : 6 km → areal 1 cm² : **36 km²**. Areal 1 cm² : 36 km² → linear = √ → 1 cm : 6 km.","am":"ቀጥተኛ 1 ሴ.ሜ : 6 ኪ.ሜ → ስፋት 1 ሴ.ሜ² : **36 ኪ.ሜ²**። ስፋት 1 ሴ.ሜ² : 36 ኪ.ሜ² → ቀጥተኛ = √ → 1 ሴ.ሜ : 6 ኪ.ሜ።"}},{"type":"keypoint","variant":"note","title":{"en":"Ahead of class","am":"ከክፍሉ ቀድሞ"},"text":{"en":"Your class has not reached this yet, but it is one of the **most examined** map skills.","am":"ክፍላችሁ ገና እዚህ አልደረሰም፤ ግን በፈተና **በብዛት ከሚጠየቁ** የካርታ ክህሎቶች አንዱ ነው።"}}]'::jsonb),
    (v_lesson_id, 2, 'Finding the scale from a known distance', 'ከታወቀ ርቀት መለኪያ ማግኘት', 'map-pin',
     '[{"type":"worked","title":{"en":"Addis Ababa to Mekele","am":"ከአዲስ አበባ እስከ መቀሌ"},"problem":{"en":"On a map, Addis Ababa to Mekele measures 3 cm. The real distance is 555 km. Find the scale.","am":"በአንድ ካርታ ላይ ከአዲስ አበባ እስከ መቀሌ 3 ሴ.ሜ ይለካል። እውነተኛው ርቀት 555 ኪ.ሜ ነው። መለኪያውን ፈልጉ።"},"steps":[{"text":{"en":"Scale = map distance : ground distance = 3 cm : 555 km","am":"መለኪያ = የካርታ ርቀት : የመሬት ርቀት = 3 ሴ.ሜ : 555 ኪ.ሜ"},"why":{"en":"Always map distance first.","am":"ሁልጊዜ የካርታ ርቀት ይቀድማል።"}},{"text":{"en":"Divide both by 3: 1 cm : 185 km","am":"ሁለቱንም በ3 አካፍሉ፦ 1 ሴ.ሜ : 185 ኪ.ሜ"},"why":{"en":"We want \"1 cm stands for ...\".","am":"«1 ሴ.ሜ ... ይወክላል» እንዲሆን እንፈልጋለን።"}},{"text":{"en":"185 km = 185 × 100,000 cm = 18,500,000 cm","am":"185 ኪ.ሜ = 185 × 100,000 ሴ.ሜ = 18,500,000 ሴ.ሜ"},"why":{"en":"A ratio needs the same unit on both sides.","am":"ጥምርታ በሁለቱም በኩል ተመሳሳይ መለኪያ ይፈልጋል።"}}],"answer":{"en":"1 : 18,500,000","am":"1 : 18,500,000"}}]'::jsonb),
    (v_lesson_id, 3, 'Finding the scale from latitude', 'ከኬክሮስ መለኪያ ማግኘት', 'globe',
     '[{"type":"paragraph","text":{"en":"**1° of latitude ≈ 111 km**, because the earth''s circumference (40,000 km) ÷ 360° ≈ 111 km.","am":"**1° ኬክሮስ ≈ 111 ኪ.ሜ** ነው፤ ምክንያቱም የምድር ዙሪያ (40,000 ኪ.ሜ) ÷ 360° ≈ 111 ኪ.ሜ።"}},{"type":"worked","title":{"en":"Using 5°N and 10°N","am":"5°ሰ እና 10°ሰን በመጠቀም"},"problem":{"en":"On a map the lines 5°N and 10°N are 3 cm apart. Find the scale.","am":"በአንድ ካርታ ላይ የ5°ሰ እና የ10°ሰ መስመሮች በ3 ሴ.ሜ ይራራቃሉ። መለኪያውን ፈልጉ።"},"steps":[{"text":{"en":"10° − 5° = 5°","am":"10° − 5° = 5°"},"why":{"en":"Find how many degrees apart the lines are.","am":"መስመሮቹ በስንት ዲግሪ እንደሚራራቁ ፈልጉ።"}},{"text":{"en":"5 × 111 km = 555 km","am":"5 × 111 ኪ.ሜ = 555 ኪ.ሜ"},"why":{"en":"Each degree of latitude is about 111 km.","am":"እያንዳንዱ የኬክሮስ ዲግሪ ወደ 111 ኪ.ሜ ይሆናል።"}},{"text":{"en":"3 cm : 555 km = 1 cm : 185 km","am":"3 ሴ.ሜ : 555 ኪ.ሜ = 1 ሴ.ሜ : 185 ኪ.ሜ"},"why":{"en":"Same as the previous example.","am":"ከቀደመው ምሳሌ ጋር አንድ ነው።"}}],"answer":{"en":"1 : 18,500,000","am":"1 : 18,500,000"}}]'::jsonb),
    (v_lesson_id, 4, 'Measuring area', 'ስፋት መለካት', 'layers',
     '[{"type":"worked","title":{"en":"Farm land","am":"የእርሻ መሬት"},"problem":{"en":"A farm on a map is 2 cm × 4 cm. The scale is 1 cm : 2 km. Find the ground area.","am":"በካርታ ላይ አንድ እርሻ 2 ሴ.ሜ × 4 ሴ.ሜ ነው። መለኪያው 1 ሴ.ሜ : 2 ኪ.ሜ ነው። የመሬቱን ስፋት ፈልጉ።"},"steps":[{"text":{"en":"Length: 2 cm × 2 km = 4 km","am":"ርዝመት፦ 2 ሴ.ሜ × 2 ኪ.ሜ = 4 ኪ.ሜ"},"why":{"en":"Turn each map length into a ground length first.","am":"መጀመሪያ እያንዳንዱን የካርታ ርዝመት ወደ መሬት ርዝመት ቀይሩ።"}},{"text":{"en":"Width: 4 cm × 2 km = 8 km","am":"ወርድ፦ 4 ሴ.ሜ × 2 ኪ.ሜ = 8 ኪ.ሜ"},"why":{"en":"Same rule for the other side.","am":"ለሌላው ጎንም ተመሳሳይ ደንብ።"}},{"text":{"en":"Area = 4 km × 8 km = 32 km²","am":"ስፋት = 4 ኪ.ሜ × 8 ኪ.ሜ = 32 ኪ.ሜ²"},"why":{"en":"Rectangle: area = length × width.","am":"አራት ማዕዘን፦ ስፋት = ርዝመት × ወርድ።"}}],"answer":{"en":"32 km² (check: map area 8 cm² × areal scale 4 km² per cm² = 32 km²)","am":"32 ኪ.ሜ² (ማረጋገጫ፦ የካርታ ስፋት 8 ሴ.ሜ² × በሴ.ሜ² 4 ኪ.ሜ² = 32 ኪ.ሜ²)"}},{"type":"paragraph","text":{"en":"For an **irregular shape** (like a lake), use the **grid-square method**: count the squares it covers, then convert with the areal scale.","am":"ለ**ያልተስተካከለ ቅርጽ** (እንደ ሐይቅ) **የፍርግርግ ካሬ ዘዴን** ተጠቀሙ፦ የሚሸፍናቸውን ካሬዎች ቁጠሩ፣ ከዚያ በስፋት መለኪያው ቀይሩ።"}}]'::jsonb),
    (v_lesson_id, 5, 'Direction and bearing', 'አቅጣጫና አቅጣጫ መለኪያ', 'compass',
     '[{"type":"paragraph","text":{"en":"A **bearing** is measured in degrees **clockwise from north** (north = 0°).","am":"**አቅጣጫ መለኪያ (Bearing)** ከ**ሰሜን በሰዓት አቅጣጫ** በዲግሪ ይለካል (ሰሜን = 0°)።"}},{"type":"list","ordered":true,"items":[{"en":"Draw a pencil line joining A and B.","am":"A እና Bን የሚያገናኝ የእርሳስ መስመር ሳሉ።"},{"en":"At A, draw a line pointing to true north.","am":"በA ላይ ወደ እውነተኛ ሰሜን የሚያመለክት መስመር ሳሉ።"},{"en":"Put the protractor centre on A; measure clockwise from north to line AB.","am":"የፕሮትራክተሩን መሃል በA ላይ አድርጉ፤ ከሰሜን ወደ AB መስመር በሰዓት አቅጣጫ ለኩ።"},{"en":"State it in degrees or compass points.","am":"በዲግሪ ወይም በኮምፓስ አቅጣጫ ግለጹ።"}]},{"type":"example","title":{"en":"Module answer","am":"የሞጁሉ መልስ"},"text":{"en":"Point B bears **135°** from A, which is roughly **south-east (SE)**.","am":"ነጥብ B ከA **135°** ላይ ነው፤ ይህም በግምት **ደቡብ ምሥራቅ (SE)** ነው።"}}]'::jsonb),
    (v_lesson_id, 6, 'Enlarging and reducing a scale', 'መለኪያን ማስፋትና ማሳነስ', 'scan-search',
     '[{"type":"worked","title":{"en":"Common exam question","am":"የተለመደ የፈተና ጥያቄ"},"problem":{"en":"A map of scale 1:400,000 is enlarged 4 times. What is the new scale?","am":"መለኪያው 1:400,000 የሆነ ካርታ 4 ጊዜ ተሰፋ። አዲሱ መለኪያ ስንት ነው?"},"steps":[{"text":{"en":"Enlarging makes every map distance 4 times longer.","am":"ማስፋት እያንዳንዱን የካርታ ርቀት 4 ጊዜ ያረዝማል።"},"why":{"en":"The ground stays the same; only the picture grows.","am":"መሬቱ አይለወጥም፤ ሥዕሉ ብቻ ያድጋል።"}},{"text":{"en":"So 4 cm now stands for 400,000 cm → 1 cm stands for 400,000 ÷ 4.","am":"ስለዚህ 4 ሴ.ሜ አሁን 400,000 ሴ.ሜን ይወክላል → 1 ሴ.ሜ 400,000 ÷ 4ን ይወክላል።"},"why":{"en":"Enlarge → DIVIDE the denominator.","am":"ማስፋት → ተከፋዩን አካፍሉ።"}},{"text":{"en":"400,000 ÷ 4 = 100,000","am":"400,000 ÷ 4 = 100,000"}}],"answer":{"en":"1 : 100,000 (a larger scale)","am":"1 : 100,000 (ትልቅ መለኪያ)"}},{"type":"tip","title":{"en":"Rule","am":"ደንብ"},"text":{"en":"**Enlarge → divide** the denominator. **Reduce → multiply** it.","am":"**ማስፋት → ተከፋዩን አካፍሉ።** **ማሳነስ → አባዙት።**"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Scale and Measurement', 'ፈተና፦ መለኪያና መለካት', '11 questions, most in national-exam style.', '11 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', true, 'A map of scale 1:400,000 is enlarged 4 times. The new scale is:', 'መለኪያው 1:400,000 የሆነ ካርታ 4 ጊዜ ተሰፋ። አዲሱ መለኪያ፦',
     array['1:1,600,000', '1:100,000', '1:400,000', '1:4,000,000']::text[],
     array['1:1,600,000', '1:100,000', '1:400,000', '1:4,000,000']::text[],
     1, null, '[]'::jsonb, null,
     'Enlarging divides the denominator: 400,000 ÷ 4 = 100,000. 1:1,600,000 is the trap (that is reducing).', 'ማስፋት ተከፋዩን ያካፍላል፦ 400,000 ÷ 4 = 100,000። 1:1,600,000 ወጥመዱ ነው (ያ ማሳነስ ነው)።'),
    (v_quiz_id, 2, 'choice', true, 'If the linear scale is 1 cm : 6 km, the areal scale is:', 'ቀጥተኛው መለኪያ 1 ሴ.ሜ : 6 ኪ.ሜ ከሆነ የስፋት መለኪያው፦',
     array['1 cm² : 6 km²', '1 cm² : 12 km²', '1 cm² : 36 km²', '1 cm² : 3 km²']::text[],
     array['1 ሴ.ሜ² : 6 ኪ.ሜ²', '1 ሴ.ሜ² : 12 ኪ.ሜ²', '1 ሴ.ሜ² : 36 ኪ.ሜ²', '1 ሴ.ሜ² : 3 ኪ.ሜ²']::text[],
     2, null, '[]'::jsonb, null,
     'Areal scale = (linear)² = 6² = 36.', 'የስፋት መለኪያ = (ቀጥተኛ)² = 6² = 36።'),
    (v_quiz_id, 3, 'choice', true, 'An areal scale of 1 cm² : 25 km² gives a linear scale of:', '1 ሴ.ሜ² : 25 ኪ.ሜ² የስፋት መለኪያ የሚሰጠው ቀጥተኛ መለኪያ፦',
     array['1 cm : 5 km', '1 cm : 25 km', '1 cm : 12.5 km', '1 cm : 625 km']::text[],
     array['1 ሴ.ሜ : 5 ኪ.ሜ', '1 ሴ.ሜ : 25 ኪ.ሜ', '1 ሴ.ሜ : 12.5 ኪ.ሜ', '1 ሴ.ሜ : 625 ኪ.ሜ']::text[],
     0, null, '[]'::jsonb, null,
     'Linear = √areal = √25 = 5.', 'ቀጥተኛ = √ስፋት = √25 = 5።'),
    (v_quiz_id, 4, 'choice', true, '3 cm on a map represents 555 km. The scale is:', 'በካርታ ላይ 3 ሴ.ሜ 555 ኪ.ሜን ይወክላል። መለኪያው፦',
     array['1:185,000', '1:1,850,000', '1:18,500,000', '1:555,000']::text[],
     array['1:185,000', '1:1,850,000', '1:18,500,000', '1:555,000']::text[],
     2, null, '[]'::jsonb, null,
     '1 cm : 185 km = 185 × 100,000 cm = 18,500,000 cm.', '1 ሴ.ሜ : 185 ኪ.ሜ = 185 × 100,000 ሴ.ሜ = 18,500,000 ሴ.ሜ።'),
    (v_quiz_id, 5, 'choice', false, 'One degree of latitude is about:', 'አንድ ዲግሪ ኬክሮስ በግምት፦',
     array['11 km', '111 km', '360 km', '1,000 km']::text[],
     array['11 ኪ.ሜ', '111 ኪ.ሜ', '360 ኪ.ሜ', '1,000 ኪ.ሜ']::text[],
     1, null, '[]'::jsonb, null,
     '40,000 km ÷ 360° ≈ 111 km.', '40,000 ኪ.ሜ ÷ 360° ≈ 111 ኪ.ሜ።'),
    (v_quiz_id, 6, 'choice', true, 'A farm on a 1 cm : 2 km map is 2 cm by 4 cm. Its real area is:', 'በ1 ሴ.ሜ : 2 ኪ.ሜ ካርታ ላይ አንድ እርሻ 2 ሴ.ሜ በ4 ሴ.ሜ ነው። እውነተኛ ስፋቱ፦',
     array['8 km²', '16 km²', '32 km²', '64 km²']::text[],
     array['8 ኪ.ሜ²', '16 ኪ.ሜ²', '32 ኪ.ሜ²', '64 ኪ.ሜ²']::text[],
     2, null, '[]'::jsonb, null,
     '4 km × 8 km = 32 km². 16 km² is the trap of using the linear scale on the area.', '4 ኪ.ሜ × 8 ኪ.ሜ = 32 ኪ.ሜ²። 16 ኪ.ሜ² ቀጥተኛውን መለኪያ በስፋት ላይ የመጠቀም ወጥመድ ነው።'),
    (v_quiz_id, 7, 'choice', false, 'A bearing is measured:', 'አቅጣጫ መለኪያ የሚለካው፦',
     array['Anticlockwise from south', 'Clockwise from north', 'Clockwise from east', 'From the equator']::text[],
     array['ከደቡብ በተቃራኒ የሰዓት አቅጣጫ', 'ከሰሜን በሰዓት አቅጣጫ', 'ከምሥራቅ በሰዓት አቅጣጫ', 'ከወገብ ምድር']::text[],
     1, null, '[]'::jsonb, null,
     'North = 0°, measured clockwise.', 'ሰሜን = 0°፣ በሰዓት አቅጣጫ ይለካል።'),
    (v_quiz_id, 8, 'choice', false, 'A point that bears 135° from A lies roughly:', 'ከA 135° ላይ ያለ ነጥብ በግምት የሚገኘው፦',
     array['North-east', 'South-east', 'South-west', 'North-west']::text[],
     array['ሰሜን ምሥራቅ', 'ደቡብ ምሥራቅ', 'ደቡብ ምዕራብ', 'ሰሜን ምዕራብ']::text[],
     1, null, '[]'::jsonb, null,
     '90° is east and 180° is south, so 135° is between them: south-east.', '90° ምሥራቅ፣ 180° ደቡብ ነው፤ 135° በመካከላቸው ነው፦ ደቡብ ምሥራቅ።'),
    (v_quiz_id, 9, 'choice', false, 'The area of an irregular shape such as a lake is best measured by:', 'እንደ ሐይቅ ያለ ያልተስተካከለ ቅርጽ ስፋት በተሻለ የሚለካው በ፦',
     array['The grid-square method', 'A rain gauge', 'The bearing method', 'A thermometer']::text[],
     array['የፍርግርግ ካሬ ዘዴ', 'የዝናብ መለኪያ', 'የአቅጣጫ መለኪያ ዘዴ', 'ቴርሞሜትር']::text[],
     0, null, '[]'::jsonb, null,
     'Count the grid squares it covers, then convert.', 'የሚሸፍናቸውን ካሬዎች ቁጠሩ፣ ከዚያ ቀይሩ።'),
    (v_quiz_id, 10, 'choice', true, 'A map of scale 1:50,000 is reduced to half its size. The new scale is:', 'መለኪያው 1:50,000 የሆነ ካርታ ወደ ግማሽ መጠኑ አነሰ። አዲሱ መለኪያ፦',
     array['1:25,000', '1:100,000', '1:50,000', '1:500,000']::text[],
     array['1:25,000', '1:100,000', '1:50,000', '1:500,000']::text[],
     1, null, '[]'::jsonb, null,
     'Reducing multiplies the denominator: 50,000 × 2 = 100,000.', 'ማሳነስ ተከፋዩን ያባዛል፦ 50,000 × 2 = 100,000።'),
    (v_quiz_id, 11, 'choice', true, 'A distance of 4 cm on a 1:250,000 map is:', 'በ1:250,000 ካርታ ላይ 4 ሴ.ሜ ርቀት፦',
     array['1 km', '10 km', '25 km', '100 km']::text[],
     array['1 ኪ.ሜ', '10 ኪ.ሜ', '25 ኪ.ሜ', '100 ኪ.ሜ']::text[],
     1, null, '[]'::jsonb, null,
     '4 × 250,000 = 1,000,000 cm = 10 km.', '4 × 250,000 = 1,000,000 ሴ.ሜ = 10 ኪ.ሜ።');
end
$migration$;
