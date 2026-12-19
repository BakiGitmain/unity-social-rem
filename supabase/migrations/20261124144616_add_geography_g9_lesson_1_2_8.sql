-- Lesson 1.2.8 Landforms, Slopes and Gradient on Contour Maps
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-8.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.8') then
    raise exception 'Lesson 1.2.8 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.8', '1-2-8', 15, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-8', sort_order = 15, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Landforms, Slopes and Gradient on Contour Maps', title_am = 'በኮንቱር ካርታ ላይ የመሬት ቅርጾች፣ ቁልቁለቶችና ዝንባሌ',
    summary_en = 'Reading landforms from contour patterns (hill, depression, valley, ridge, plateau, saddle, cliff), the five types of slope, and calculating gradient as a ratio, a percentage and in degrees.', summary_am = 'ከኮንቱር ቅርጾች የመሬት ቅርጾችን ማንበብ (ኮረብታ፣ ጉድጓድ፣ ሸለቆ፣ ሸንተረር፣ አምባ፣ ኮርቻ፣ ገደል)፣ አምስቱ የቁልቁለት ዓይነቶች፣ እና ዝንባሌን በጥምርታ፣ በመቶኛና በዲግሪ ማስላት።',
    minutes = 12, main_topics = '[{"title":{"en":"Landforms","am":"የመሬት ቅርጾች"},"points":[{"en":"Closed, rising to centre = hill; falling to centre = depression.","am":"የተዘጉ፣ ወደ መሃል የሚጨምሩ = ኮረብታ፤ የሚቀንሱ = ጉድጓድ።"},{"en":"Valley V points upstream; ridge V points downhill.","am":"የሸለቆ V ወደ ላይኛው ወንዝ ይጠቁማል፤ የሸንተረር V ወደ ቁልቁለቱ።"}]},{"title":{"en":"Slopes","am":"ቁልቁለቶች"},"points":[{"en":"Concave: wide at base, close at top. Convex: the opposite.","am":"ጎድጓዳ፦ ከታች የተራራቁ፣ ከላይ የተቀራረቡ። ጉብታማ፦ ተቃራኒው።"},{"en":"Even, terraced, escarpment (scarp steep, dip gentle).","am":"እኩል፣ እርከናማ፣ ኤስካርፕመንት (ስካርፕ ገደላማ፣ ዲፕ ለስላሳ)።"}]},{"title":{"en":"Gradient","am":"ዝንባሌ"},"points":[{"en":"AD ÷ distance, same units; ratio 1:n, %, degrees.","am":"AD ÷ ርቀት፣ ተመሳሳይ መለኪያ፤ ጥምርታ 1:n፣ %፣ ዲግሪ።"},{"en":"Addis–Adama: 1:143, 0.7 %, ≈ 0.4°.","am":"አዲስ–አዳማ፦ 1:143፣ 0.7 %፣ ≈ 0.4°።"}]}]'::jsonb, glossary = '[{"term":{"en":"Depression","am":"ጉድጓድ"},"definition":{"en":"A low area shown by closed contours whose values decrease toward the centre.","am":"ቁጥሮቻቸው ወደ መሃል የሚቀንሱ የተዘጉ ኮንቱሮች የሚያሳዩት ዝቅ ያለ ቦታ።"}},{"term":{"en":"Saddle","am":"ኮርቻ"},"definition":{"en":"A low point (pass) between two hills.","am":"በሁለት ኮረብታዎች መካከል ያለ ዝቅ ያለ ቦታ (መተላለፊያ)።"}},{"term":{"en":"Concave","am":"ጎድጓዳ ቁልቁለት"},"definition":{"en":"A slope steep at the top and gentle below: contours wide at the base, close at the top.","am":"ከላይ ገደላማ ከታች ለስላሳ ቁልቁለት፦ ኮንቱሮች ከታች የተራራቁ ከላይ የተቀራረቡ።"}},{"term":{"en":"Convex","am":"ጉብታማ ቁልቁለት"},"definition":{"en":"A slope steep at the bottom and gentle above: contours close at the base, wide at the top.","am":"ከታች ገደላማ ከላይ ለስላሳ ቁልቁለት፦ ኮንቱሮች ከታች የተቀራረቡ ከላይ የተራራቁ።"}},{"term":{"en":"Escarpment","am":"ኤስካርፕመንት"},"definition":{"en":"The steep edge of a plateau.","am":"የአምባ ገደላማ ጠርዝ።"}},{"term":{"en":"Scarp slope","am":"ስካርፕ ቁልቁለት"},"definition":{"en":"The steep side of a ridge.","am":"የሸንተረር ገደላማ ጎን።"}},{"term":{"en":"Dip slope","am":"ዲፕ ቁልቁለት"},"definition":{"en":"The gentle side of a ridge.","am":"የሸንተረር ለስላሳ ጎን።"}},{"term":{"en":"Gradient","am":"ዝንባሌ"},"definition":{"en":"The rate of slope: altitude difference divided by horizontal distance.","am":"የቁልቁለት መጠን፦ የከፍታ ልዩነት በአግድም ርቀት ሲካፈል።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[{"id":"p1","question":{"en":"Define the term \"cliff\".","am":"«ገደል (Cliff)» የሚለውን ቃል ተርጉሙ።"},"tip":{"en":"Think about how contour lines look at a cliff.","am":"በገደል ላይ የኮንቱር መስመሮች እንዴት እንደሚታዩ አስቡ።"},"hints":[{"en":"It is almost vertical.","am":"ቀጥ ያለ ማለት ይቻላል።"}],"answers":[],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"A cliff is a very steep (almost vertical) rock face.","am":"ገደል በጣም ገደላማ (ቀጥ ያለ ማለት ይቻላል) የዐለት ገጽ ነው።"}},{"text":{"en":"On a map, contour lines run together (merge) there.","am":"በካርታ ላይ የኮንቱር መስመሮች እዚያ ይቀላቀላሉ።"}}],"answer":{"en":"A very steep, almost vertical slope; contour lines merge into one.","am":"በጣም ገደላማ፣ ቀጥ ያለ ማለት የሚቻል ቁልቁለት፤ የኮንቱር መስመሮች ወደ አንድ ይቀላቀላሉ።"}}}]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'Hills and depressions', 'ኮረብታዎችና ጉድጓዶች', 'mountain',
     '[{"type":"points","items":[{"icon":"mountain","title":{"en":"Hill / mountain","am":"ኮረብታ / ተራራ"},"text":{"en":"Closed contours, values **increase** toward the centre (e.g. 1000, 2000, 3000 m); peak in the middle.","am":"የተዘጉ ኮንቱሮች፣ ቁጥሮች ወደ መሃል **ይጨምራሉ** (ለምሳሌ 1000፣ 2000፣ 3000 ሜ)፤ ጫፉ መሃል ላይ ነው።"}},{"icon":"droplets","title":{"en":"Depression","am":"ጉድጓድ (Depression)"},"text":{"en":"Closed contours, values **decrease** toward the centre (e.g. 5000 → 3000 → 1000 m).","am":"የተዘጉ ኮንቱሮች፣ ቁጥሮች ወደ መሃል **ይቀንሳሉ** (ለምሳሌ 5000 → 3000 → 1000 ሜ)።"}}]},{"type":"tip","title":{"en":"Read the numbers!","am":"ቁጥሮቹን አንብቡ!"},"text":{"en":"Both look like rings. **Only the numbers** tell a hill from a depression.","am":"ሁለቱም ቀለበት ይመስላሉ። ኮረብታን ከጉድጓድ የሚለዩት **ቁጥሮቹ ብቻ** ናቸው።"}},{"type":"keypoint","variant":"note","title":{"en":"Notes example","am":"የማስታወሻ ምሳሌ"},"text":{"en":"The notebook''s hill example shows 7000/5000; any numbers that rise toward the centre work. Simple ones are used here.","am":"የደብተሩ የኮረብታ ምሳሌ 7000/5000 ያሳያል፤ ወደ መሃል የሚጨምር ማንኛውም ቁጥር ይሠራል። እዚህ ቀላሎቹ ተጠቅመናል።"}}]'::jsonb),
    (v_lesson_id, 2, 'Valleys, ridges and other landforms', 'ሸለቆዎች፣ ሸንተረሮችና ሌሎች የመሬት ቅርጾች', 'route',
     '[{"type":"table","headers":[{"en":"Contour pattern","am":"የኮንቱር ቅርጽ"},{"en":"Landform","am":"የመሬት ቅርጽ"}],"rows":[[{"en":"V-shapes pointing **upstream** (to higher ground)","am":"ወደ **ላይኛው ወንዝ** (ወደ ከፍታ) የሚጠቁሙ V ቅርጾች"},{"en":"Valley","am":"ሸለቆ"}],[{"en":"V/U-shapes pointing to **lower** ground","am":"ወደ **ዝቅታ** የሚጠቁሙ V/U ቅርጾች"},{"en":"Ridge / spur","am":"ሸንተረር / ስፐር"}],[{"en":"Close lines at the edge, wide flat top","am":"በጠርዝ የተቀራረቡ፣ ሰፊ ጠፍጣፋ ጫፍ"},{"en":"Plateau","am":"አምባ"}],[{"en":"Very widely spaced lines","am":"በጣም የተራራቁ መስመሮች"},{"en":"Plain","am":"ሜዳ"}],[{"en":"Low point between two hills","am":"በሁለት ኮረብታዎች መካከል ያለ ዝቅ ያለ ቦታ"},{"en":"Saddle / pass (col)","am":"ኮርቻ / መተላለፊያ"}],[{"en":"Lines merge into one","am":"መስመሮች ወደ አንድ ይቀላቀላሉ"},{"en":"Cliff","am":"ገደል"}]]},{"type":"paragraph","text":{"en":"Steep slopes (close lines) mean mountain land; gentle slopes (wide lines) mean a plain (ሜዳ).","am":"ገደላማ ቁልቁለቶች (የተቀራረቡ መስመሮች) ተራራማ መሬትን፣ ለስላሳ ቁልቁለቶች (የተራራቁ መስመሮች) ሜዳን ያመለክታሉ።"}}]'::jsonb),
    (v_lesson_id, 3, 'What makes a slope steep?', 'ቁልቁለትን ገደላማ የሚያደርገው ምንድን ነው?', 'trees',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Slope","am":"ቁልቁለት (Slope)"},"text":{"en":"A **slope** is the upward or downward inclination of a surface: how far it leans away from the horizontal.","am":"**ቁልቁለት (Slope)** የአንድ ገጽ ወደ ላይ ወይም ወደ ታች ማዘንበል ነው፤ ከአግድም ምን ያህል እንደሚያዘነብል።"}},{"type":"list","items":[{"en":"**Spacing:** closer contours = steeper slope.","am":"**ርቀት፦** የተቀራረቡ ኮንቱሮች = ገደላማ ቁልቁለት።"},{"en":"**Vertical interval:** a bigger V.I. = a steeper slope for the same spacing.","am":"**ቋሚ ክፍተት፦** በተመሳሳይ ርቀት ትልቅ V.I. = ገደላማ ቁልቁለት።"}]}]'::jsonb),
    (v_lesson_id, 4, 'Types of slope', 'የቁልቁለት ዓይነቶች', 'layers',
     '[{"type":"table","headers":[{"en":"Slope","am":"ቁልቁለት"},{"en":"Contour spacing","am":"የኮንቱር ርቀት"},{"en":"Steep part","am":"ገደላማው ክፍል"}],"rows":[[{"en":"Even (uniform)","am":"እኩል (Even)"},{"en":"Equal spacing throughout","am":"በሙሉ እኩል ርቀት"},{"en":"Same everywhere","am":"በሁሉም ቦታ አንድ"}],[{"en":"Concave","am":"ጎድጓዳ (Concave)"},{"en":"Wide at the base, close at the top","am":"ከታች የተራራቁ፣ ከላይ የተቀራረቡ"},{"en":"Top","am":"ላይኛው"}],[{"en":"Convex","am":"ጉብታማ (Convex)"},{"en":"Close at the base, wide at the top","am":"ከታች የተቀራረቡ፣ ከላይ የተራራቁ"},{"en":"Bottom","am":"ታችኛው"}],[{"en":"Terraced (stepped)","am":"እርከናማ (Terraced)"},{"en":"Alternately close and wide","am":"በየተራ የተቀራረቡና የተራራቁ"},{"en":"Several steps","am":"በበርካታ ደረጃዎች"}]]},{"type":"tip","title":{"en":"Memory trick","am":"የማስታወሻ ዘዴ"},"text":{"en":"con**CAVE** = a cave at the bottom: the opening (wide spacing) is **down**.","am":"con**CAVE** = ዋሻ ከታች ነው፤ ክፍቱ (የተራራቀው ርቀት) **ታች** ነው።"}},{"type":"keypoint","variant":"note","title":{"en":"Notes correction","am":"የማስታወሻ እርማት"},"text":{"en":"Notes list an \"undulated slope\". In exams use **terraced (stepped) slope**; \"undulating\" is only an everyday word.","am":"ማስታወሻው «undulated slope» ይላል። በፈተና **terraced (stepped) slope** ተጠቀሙ፤ «undulating» የዕለት ተዕለት ቃል ብቻ ነው።"}}]'::jsonb),
    (v_lesson_id, 5, 'Escarpment: scarp and dip slope', 'ገደል (Escarpment)፦ ስካርፕና ዲፕ', 'mountain-snow',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Escarpment","am":"ኤስካርፕመንት (Escarpment)"},"text":{"en":"An **escarpment** is the steep edge of a plateau, where the plateau ends and the lowland starts.","am":"**ኤስካርፕመንት** አምባው አልቆ ቆላው የሚጀምርበት የአምባ ገደላማ ጠርዝ ነው።"}},{"type":"points","items":[{"icon":"mountain-snow","title":{"en":"Scarp slope","am":"ስካርፕ ቁልቁለት (Scarp slope)"},"text":{"en":"The steep side of a ridge (close contours).","am":"የሸንተረሩ ገደላማ ጎን (የተቀራረቡ ኮንቱሮች)።"}},{"icon":"sprout","title":{"en":"Dip slope","am":"ዲፕ ቁልቁለት (Dip slope)"},"text":{"en":"The gentle side of a ridge (wide contours).","am":"የሸንተረሩ ለስላሳ ጎን (የተራራቁ ኮንቱሮች)።"}}]}]'::jsonb),
    (v_lesson_id, 6, 'Gradient', 'ዝንባሌ (Gradient)', 'ruler',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Gradient","am":"ዝንባሌ (Gradient)"},"text":{"en":"**Gradient** = altitude difference ÷ horizontal (ground) distance, both in the **same unit**.","am":"**ዝንባሌ** = የከፍታ ልዩነት ÷ አግድም (የመሬት) ርቀት፤ ሁለቱም በ**ተመሳሳይ መለኪያ**።"}},{"type":"list","items":[{"en":"As a ratio: **1 : n** (n = distance ÷ altitude difference).","am":"በጥምርታ፦ **1 : n** (n = ርቀት ÷ የከፍታ ልዩነት)።"},{"en":"As a percentage: (AD ÷ distance) × 100.","am":"በመቶኛ፦ (AD ÷ ርቀት) × 100።"},{"en":"In degrees: the angle whose tangent is AD ÷ distance (tan⁻¹).","am":"በዲግሪ፦ ታንጀንቱ AD ÷ ርቀት የሆነ ማዕዘን (tan⁻¹)።"}]},{"type":"keypoint","variant":"note","title":{"en":"Module wording","am":"የሞጁሉ አገላለጽ"},"text":{"en":"The module writes degrees as (AD ÷ MD) × 60°. That shortcut is only rough; the exact way is tan⁻¹(AD ÷ MD).","am":"ሞጁሉ ዲግሪን (AD ÷ MD) × 60° ብሎ ይጽፋል። ያ አቋራጭ ግምታዊ ብቻ ነው፤ ትክክለኛው tan⁻¹(AD ÷ MD) ነው።"}}]'::jsonb),
    (v_lesson_id, 7, 'Worked example: Addis Ababa to Adama', 'የተሠራ ምሳሌ፦ ከአዲስ አበባ እስከ አዳማ', 'route',
     '[{"type":"worked","title":{"en":"Module activity","am":"የሞጁሉ ተግባር"},"problem":{"en":"Addis Ababa is about 2,400 m and Adama about 1,700 m. On a 1:1,000,000 map they are 10 cm apart. Find the gradient as a ratio, a percentage and in degrees.","am":"አዲስ አበባ ወደ 2,400 ሜ፣ አዳማ ወደ 1,700 ሜ ነው። በ1:1,000,000 ካርታ ላይ በ10 ሴ.ሜ ይራራቃሉ። ዝንባሌውን በጥምርታ፣ በመቶኛና በዲግሪ ፈልጉ።"},"steps":[{"text":{"en":"Altitude difference = 2,400 − 1,700 = 700 m","am":"የከፍታ ልዩነት = 2,400 − 1,700 = 700 ሜ"},"why":{"en":"Subtract the lower height from the higher.","am":"ዝቅተኛውን ከፍታ ከከፍተኛው ቀንሱ።"}},{"text":{"en":"Ground distance = 10 cm × 1,000,000 = 10,000,000 cm = 100 km = 100,000 m","am":"የመሬት ርቀት = 10 ሴ.ሜ × 1,000,000 = 10,000,000 ሴ.ሜ = 100 ኪ.ሜ = 100,000 ሜ"},"why":{"en":"Both numbers must be in metres.","am":"ሁለቱም ቁጥሮች በሜትር መሆን አለባቸው።"}},{"text":{"en":"Ratio: 700 : 100,000 = 1 : 142.9 ≈ 1 : 143","am":"ጥምርታ፦ 700 : 100,000 = 1 : 142.9 ≈ 1 : 143"},"why":{"en":"Divide both sides by 700.","am":"ሁለቱንም ጎኖች በ700 አካፍሉ።"}},{"text":{"en":"Percent: (700 ÷ 100,000) × 100 = 0.7 %","am":"መቶኛ፦ (700 ÷ 100,000) × 100 = 0.7 %"},"why":{"en":"Multiply the fraction by 100.","am":"ክፍልፋዩን በ100 አባዙ።"}},{"text":{"en":"Degrees: tan⁻¹(0.007) ≈ 0.4°","am":"ዲግሪ፦ tan⁻¹(0.007) ≈ 0.4°"},"why":{"en":"A very gentle slope.","am":"በጣም ለስላሳ ቁልቁለት።"}}],"answer":{"en":"1 : 143, 0.7 %, about 0.4°","am":"1 : 143፣ 0.7 %፣ ወደ 0.4°"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Landforms, Slopes and Gradient', 'ፈተና፦ የመሬት ቅርጾች፣ ቁልቁለቶችና ዝንባሌ', '12 questions, most in national-exam style.', '12 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Closed contours with values increasing toward the centre show a:', 'ቁጥሮቻቸው ወደ መሃል የሚጨምሩ የተዘጉ ኮንቱሮች የሚያሳዩት፦',
     array['Depression', 'Hill', 'Valley', 'Plain']::text[],
     array['ጉድጓድ', 'ኮረብታ', 'ሸለቆ', 'ሜዳ']::text[],
     1, null, '[]'::jsonb, null,
     'Rising toward the centre = the land rises to a peak.', 'ወደ መሃል መጨመር = መሬቱ ወደ ጫፍ ይወጣል።'),
    (v_quiz_id, 2, 'choice', false, 'Closed contours with values decreasing toward the centre show a:', 'ቁጥሮቻቸው ወደ መሃል የሚቀንሱ የተዘጉ ኮንቱሮች የሚያሳዩት፦',
     array['Hill', 'Depression', 'Ridge', 'Plateau']::text[],
     array['ኮረብታ', 'ጉድጓድ', 'ሸንተረር', 'አምባ']::text[],
     1, null, '[]'::jsonb, null,
     'The centre is the lowest point.', 'መሃሉ ዝቅተኛው ቦታ ነው።'),
    (v_quiz_id, 3, 'choice', false, 'Contour lines widely spaced at the base and close at the top show a:', 'ከታች የተራራቁና ከላይ የተቀራረቡ የኮንቱር መስመሮች የሚያሳዩት፦',
     array['Convex slope', 'Concave slope', 'Even slope', 'Terraced slope']::text[],
     array['ጉብታማ ቁልቁለት', 'ጎድጓዳ ቁልቁለት', 'እኩል ቁልቁለት', 'እርከናማ ቁልቁለት']::text[],
     1, null, '[]'::jsonb, null,
     'Steep at the top, gentle below = concave. Convex is the trap (opposite).', 'ከላይ ገደላማ ከታች ለስላሳ = ጎድጓዳ። ጉብታማው ወጥመዱ ነው (ተቃራኒው)።'),
    (v_quiz_id, 4, 'choice', false, 'Contour lines close at the base and wide at the top show a:', 'ከታች የተቀራረቡና ከላይ የተራራቁ የኮንቱር መስመሮች የሚያሳዩት፦',
     array['Convex slope', 'Concave slope', 'Plain', 'Depression']::text[],
     array['ጉብታማ ቁልቁለት', 'ጎድጓዳ ቁልቁለት', 'ሜዳ', 'ጉድጓድ']::text[],
     0, null, '[]'::jsonb, null,
     'Steep at the bottom = convex.', 'ከታች ገደላማ = ጉብታማ።'),
    (v_quiz_id, 5, 'choice', false, 'Contour lines that are alternately close and wide in a regular pattern show a:', 'በየተራ የተቀራረቡና የተራራቁ የኮንቱር መስመሮች የሚያሳዩት፦',
     array['Terraced (stepped) slope', 'Even slope', 'Cliff', 'Saddle']::text[],
     array['እርከናማ ቁልቁለት', 'እኩል ቁልቁለት', 'ገደል', 'ኮርቻ']::text[],
     0, null, '[]'::jsonb, null,
     'The gradient changes several times: steps.', 'ዝንባሌው በርካታ ጊዜ ይለዋወጣል፦ እርከኖች።'),
    (v_quiz_id, 6, 'choice', false, 'In a valley, the V-shapes of the contours point:', 'በሸለቆ ውስጥ የኮንቱሮቹ V ቅርጾች የሚጠቁሙት፦',
     array['Downstream (toward lower ground)', 'Upstream (toward higher ground)', 'North always', 'Nowhere']::text[],
     array['ወደ ታችኛው ወንዝ (ወደ ዝቅታ)', 'ወደ ላይኛው ወንዝ (ወደ ከፍታ)', 'ሁልጊዜ ወደ ሰሜን', 'የትም']::text[],
     1, null, '[]'::jsonb, null,
     'Valley Vs point uphill; ridge/spur Vs point downhill.', 'የሸለቆ V ወደ ከፍታ ይጠቁማል፤ የሸንተረር V ወደ ዝቅታ።'),
    (v_quiz_id, 7, 'choice', false, 'The steep side of a ridge is the:', 'የሸንተረር ገደላማ ጎን፦',
     array['Dip slope', 'Scarp slope', 'Plain', 'Valley floor']::text[],
     array['ዲፕ ቁልቁለት', 'ስካርፕ ቁልቁለት', 'ሜዳ', 'የሸለቆ ወለል']::text[],
     1, null, '[]'::jsonb, null,
     'Scarp = steep; dip = gentle.', 'ስካርፕ = ገደላማ፤ ዲፕ = ለስላሳ።'),
    (v_quiz_id, 8, 'choice', false, 'For the same contour spacing, a bigger vertical interval shows a:', 'በተመሳሳይ የኮንቱር ርቀት ትልቅ ቋሚ ክፍተት የሚያሳየው፦',
     array['Gentler slope', 'Steeper slope', 'Flat land', 'No change']::text[],
     array['ይበልጥ ለስላሳ ቁልቁለት', 'ይበልጥ ገደላማ ቁልቁለት', 'ጠፍጣፋ መሬት', 'ምንም ለውጥ የለም']::text[],
     1, null, '[]'::jsonb, null,
     'More height difference in the same distance = steeper.', 'በተመሳሳይ ርቀት ብዙ የከፍታ ልዩነት = ይበልጥ ገደላማ።'),
    (v_quiz_id, 9, 'choice', true, 'Addis Ababa (2,400 m) and Adama (1,700 m) are 10 cm apart on a 1:1,000,000 map. The gradient is about:', 'አዲስ አበባ (2,400 ሜ) እና አዳማ (1,700 ሜ) በ1:1,000,000 ካርታ ላይ በ10 ሴ.ሜ ይራራቃሉ። ዝንባሌው በግምት፦',
     array['1 : 14', '1 : 143', '1 : 1,430', '1 : 700']::text[],
     array['1 : 14', '1 : 143', '1 : 1,430', '1 : 700']::text[],
     1, null, '[]'::jsonb, null,
     '700 m in 100,000 m → 1 : 142.9.', '700 ሜ በ100,000 ሜ ውስጥ → 1 : 142.9።'),
    (v_quiz_id, 10, 'choice', true, 'A rise of 50 m over a horizontal distance of 1,000 m gives a gradient of:', 'በ1,000 ሜ አግድም ርቀት 50 ሜ ከፍታ የሚሰጠው ዝንባሌ፦',
     array['0.5 %', '5 %', '50 %', '20 %']::text[],
     array['0.5 %', '5 %', '50 %', '20 %']::text[],
     1, null, '[]'::jsonb, null,
     '(50 ÷ 1,000) × 100 = 5 %.', '(50 ÷ 1,000) × 100 = 5 %።'),
    (v_quiz_id, 11, 'choice', false, 'Contour lines merging into one line show a:', 'ወደ አንድ መስመር የሚቀላቀሉ የኮንቱር መስመሮች የሚያሳዩት፦',
     array['Cliff', 'Plain', 'Depression', 'Saddle']::text[],
     array['ገደል', 'ሜዳ', 'ጉድጓድ', 'ኮርቻ']::text[],
     0, null, '[]'::jsonb, null,
     'A vertical cliff makes the lines run together.', 'ቋሚ ገደል መስመሮቹ እንዲቀላቀሉ ያደርጋል።'),
    (v_quiz_id, 12, 'choice', false, 'A low point between two hills is a:', 'በሁለት ኮረብታዎች መካከል ያለ ዝቅ ያለ ቦታ፦',
     array['Saddle (pass)', 'Plateau', 'Spur', 'Peak']::text[],
     array['ኮርቻ (መተላለፊያ)', 'አምባ', 'ስፐር', 'ጫፍ']::text[],
     0, null, '[]'::jsonb, null,
     'A saddle or col links two hills.', 'ኮርቻ ሁለት ኮረብታዎችን ያገናኛል።');
end
$migration$;
