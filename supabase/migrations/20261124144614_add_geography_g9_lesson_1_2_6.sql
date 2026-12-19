-- Lesson 1.2.6 Representation of Relief: Traditional Methods
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-6.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.6') then
    raise exception 'Lesson 1.2.6 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.6', '1-2-6', 13, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-6', sort_order = 13, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Representation of Relief: Traditional Methods', title_am = 'የገጽታ አገላለጽ፦ ባህላዊ ዘዴዎች',
    summary_en = 'What relief is, and the five traditional ways to show it on maps (physiographic diagrams, hachures, hill shading, layer tinting, formlines) with their limitations.', summary_am = 'ገጽታ (Relief) ምን እንደሆነ፣ እና በካርታ ላይ ለማሳየት የሚጠቀሙ አምስቱ ባህላዊ ዘዴዎች (የመልክዓ ምድር ሥዕል፣ ሃቹር፣ የኮረብታ ጥላ፣ የቀለም ንብርብር፣ ፎርምላይን) ከድክመቶቻቸው ጋር።',
    minutes = 9, main_topics = '[{"title":{"en":"Relief","am":"ገጽታ"},"points":[{"en":"Relief = ups and downs of the surface.","am":"ገጽታ = የገጹ ከፍታና ዝቅታ።"},{"en":"Modern: contour lines (most accurate).","am":"ዘመናዊ፦ የኮንቱር መስመሮች (በጣም ትክክለኛ)።"}]},{"title":{"en":"Traditional methods","am":"ባህላዊ ዘዴዎች"},"points":[{"en":"Physiographic: side picture, no scale.","am":"የመልክዓ ምድር ሥዕል፦ የጎን ሥዕል፣ መለኪያ የለውም።"},{"en":"Hachures: lines along water flow; plateau = plain problem.","am":"ሃቹሮች፦ በውኃ ፍሰት አቅጣጫ መስመሮች፤ የአምባ = ሜዳ ችግር።"},{"en":"Hill shading (NW light), layer tinting (colours), formlines (approximate height).","am":"የኮረብታ ጥላ (የሰ.ም ብርሃን)፣ የቀለም ንብርብር (ቀለሞች)፣ ፎርምላይን (ግምታዊ ከፍታ)።"}]}]'::jsonb, glossary = '[{"term":{"en":"Relief","am":"ገጽታ"},"definition":{"en":"The ups and downs (heights and shapes) of the earth''s surface.","am":"የምድር ገጽ ከፍታና ዝቅታ (ከፍታዎችና ቅርጾች)።"}},{"term":{"en":"Physiographic diagram","am":"የመልክዓ ምድር ሥዕል"},"definition":{"en":"A side or oblique picture of the landscape, without exact heights or scale.","am":"ያለ ትክክለኛ ከፍታ ወይም መለኪያ ከጎን ወይም በዘመመ ማዕዘን የሚታይ የመልክዓ ምድር ሥዕል።"}},{"term":{"en":"Hachures","am":"ሃቹሮች"},"definition":{"en":"Short disconnected lines drawn in the direction water flows; close = steep.","am":"ውኃ በሚፈስበት አቅጣጫ የሚሳሉ አጫጭር ያልተያያዙ መስመሮች፤ የተቀራረቡ = ገደላማ።"}},{"term":{"en":"Hill shading","am":"የኮረብታ ጥላ"},"definition":{"en":"Showing relief with shadows as if lit from the north-west (oblique illumination).","am":"ከሰሜን ምዕራብ የበራ ይመስል ገጽታን በጥላ ማሳየት።"}},{"term":{"en":"Layer tinting","am":"የቀለም ንብርብር"},"definition":{"en":"Showing height zones with different colours.","am":"የከፍታ ቀጠናዎችን በተለያዩ ቀለሞች ማሳየት።"}},{"term":{"en":"Formline","am":"ፎርምላይን"},"definition":{"en":"A broken line joining points of approximately equal height.","am":"በግምት እኩል ከፍታ ያላቸውን ነጥቦች የሚያገናኝ የተቆራረጠ መስመር።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[{"id":"p1","question":{"en":"Give three shortcomings of hachures.","am":"የሃቹሮችን ሦስት ድክመቶች ጥቀሱ።"},"tip":{"en":"Think about flat land, heights and how hard they are to draw.","am":"ስለ ጠፍጣፋ መሬት፣ ከፍታና ለመሳል ምን ያህል አስቸጋሪ እንደሆኑ አስቡ።"},"hints":[{"en":"What happens to a plateau that is flat?","am":"ጠፍጣፋ አምባ ምን ይሆናል?"}],"answers":[],"needs_calculation":false,"solution":{"steps":[{"text":{"en":"Flat areas are unshaded, so plateaus and plains are confused.","am":"ጠፍጣፋ ቦታዎች ጥላ የላቸውም፤ አምባና ሜዳ ይምታታሉ።"}},{"text":{"en":"They give no heights or exact gradients.","am":"ከፍታ ወይም ትክክለኛ ዝንባሌ አይሰጡም።"}},{"text":{"en":"They are laborious to draw and hard to read.","am":"ለመሳል አድካሚና ለማንበብ አስቸጋሪ ናቸው።"}}],"answer":{"en":"(1) plateau/plain confusion, (2) no heights, (3) laborious and hard to read.","am":"(1) የአምባ/ሜዳ መምታታት፣ (2) ከፍታ የለም፣ (3) አድካሚና ለማንበብ አስቸጋሪ።"}}}]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'What is relief?', 'ገጽታ (Relief) ምንድን ነው?', 'mountain',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Relief","am":"ገጽታ (Relief)"},"text":{"en":"**Relief** is the ups and downs of the earth''s surface. The surface is not uniform: it has mountains, valleys and plains.","am":"**ገጽታ (Relief)** የምድር ገጽ ከፍታና ዝቅታ ነው። ገጹ ወጥ አይደለም፦ ተራሮች፣ ሸለቆዎችና ሜዳዎች አሉት።"}},{"type":"paragraph","text":{"en":"A **topographic map** is a general-purpose map, so it must show relief on flat paper.","am":"**የመልክዓ ምድር ካርታ** አጠቃላይ ዓላማ ያለው ካርታ ስለሆነ ገጽታን በጠፍጣፋ ወረቀት ላይ ማሳየት አለበት።"}},{"type":"points","items":[{"icon":"history","title":{"en":"Traditional methods","am":"ባህላዊ ዘዴዎች"},"text":{"en":"Physiographic diagrams, hachures, hill shading, layer tinting, formlines.","am":"የመልክዓ ምድር ሥዕል፣ ሃቹር፣ የኮረብታ ጥላ፣ የቀለም ንብርብር፣ ፎርምላይን።"}},{"icon":"target","title":{"en":"Modern method","am":"ዘመናዊ ዘዴ"},"text":{"en":"**Contour lines**: the most common and most accurate.","am":"**የኮንቱር መስመሮች**፦ በጣም የተለመደውና ትክክለኛው።"}}]}]'::jsonb),
    (v_lesson_id, 2, 'Physiographic diagrams', 'የመልክዓ ምድር ሥዕሎች (Physiographic diagrams)', 'mountain-snow',
     '[{"type":"paragraph","text":{"en":"Pictures of the landscape seen from the **side or at an angle (oblique)**, like a drawing. Simple and easy to understand.","am":"ከ**ጎን ወይም በዘመመ ማዕዘን** የሚታይ የመልክዓ ምድር ሥዕል። ቀላልና ለመረዳት የሚቻል።"}},{"type":"list","items":[{"en":"Not an overhead (bird''s-eye) view.","am":"ከላይ (የወፍ ዓይን) እይታ አይደለም።"},{"en":"Some details are hidden behind hills.","am":"አንዳንድ ዝርዝሮች ከኮረብታዎች ጀርባ ይደበቃሉ።"},{"en":"No exact heights or slopes; drawn without scale.","am":"ትክክለኛ ከፍታ ወይም ቁልቁለት የለም፤ ያለ መለኪያ ይሳላል።"}]},{"type":"keypoint","variant":"note","title":{"en":"Notes correction","am":"የማስታወሻ እርማት"},"text":{"en":"The class notes say \"trigonometrical diagram\". The correct term is **physiographic diagram**. (Trigonometrical points are different: see lesson 1.2.7.)","am":"የክፍል ማስታወሻው «trigonometrical diagram» ይላል። ትክክለኛው ቃል **physiographic diagram** ነው። (ትሪጎኖሜትሪካል ነጥቦች ሌላ ናቸው፦ ትምህርት 1.2.7ን ይመልከቱ።)"}}]'::jsonb),
    (v_lesson_id, 3, 'Hachures', 'ሃቹሮች (Hachures)', 'pen-line',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Hachures","am":"ሃቹሮች (Hachures)"},"text":{"en":"**Hachures** are short, disconnected lines drawn **in the direction water flows** (down the slope).","am":"**ሃቹሮች** ውኃ በሚፈስበት **አቅጣጫ** (ቁልቁለቱን ተከትለው) የሚሳሉ አጫጭር፣ ያልተያያዙ መስመሮች ናቸው።"}},{"type":"paragraph","text":{"en":"**Close together = steep slope.** Wide apart = gentle slope. Steep slopes also have shorter lines.","am":"**የተቀራረቡ = ገደላማ ቁልቁለት።** የተራራቁ = ለስላሳ ቁልቁለት። ገደላማ ቁልቁለቶች አጠር ያሉ መስመሮችም አሏቸው።"}},{"type":"list","items":[{"en":"Flat areas are left unshaded, so a **plateau and a plain look the same**.","am":"ጠፍጣፋ ቦታዎች ጥላ አይደረግባቸውም፤ ስለዚህ **አምባና ሜዳ አንድ ዓይነት ይመስላሉ**።"},{"en":"No heights or exact gradients (only qualitative).","am":"ከፍታ ወይም ትክክለኛ ዝንባሌ የለም (ጥራታዊ ብቻ)።"},{"en":"Laborious to draw and hard to read.","am":"ለመሳል አድካሚና ለማንበብ አስቸጋሪ።"}]},{"type":"paragraph","text":{"en":"Today hachures are used **with contour lines** to show escarpments, depressions and craters.","am":"ዛሬ ሃቹሮች ገደሎችን፣ ጉድጓዶችንና የእሳተ ገሞራ አፎችን ለማሳየት **ከኮንቱር መስመሮች ጋር** ይጠቀማሉ።"}}]'::jsonb),
    (v_lesson_id, 4, 'Hill shading', 'የኮረብታ ጥላ (Hill shading)', 'sun',
     '[{"type":"paragraph","text":{"en":"Also called **oblique illumination**: light is imagined coming from the **north-west**. Slopes facing away are shaded; the steeper the slope, the darker.","am":"**የዘመመ ብርሃን (Oblique illumination)** ተብሎም ይጠራል፦ ብርሃን ከ**ሰሜን ምዕራብ** እንደሚመጣ ይታሰባል። በተቃራኒ የሚመለከቱ ቁልቁለቶች ጥላ ይደረግባቸዋል፤ ቁልቁለቱ በጨመረ ቁጥር ይጨልማል።"}},{"type":"list","items":[{"en":"Gives no absolute height.","am":"ፍጹም ከፍታ አይሰጥም።"},{"en":"Does not show clearly whether ground goes up or down.","am":"መሬቱ ወደ ላይ ወይም ወደ ታች እንደሚሄድ በግልጽ አያሳይም።"},{"en":"Unshaded areas may be high or low (plateau vs plain confused); shading can hide details.","am":"ጥላ የሌላቸው ቦታዎች ከፍ ወይም ዝቅ ሊሆኑ ይችላሉ (አምባና ሜዳ ይምታታሉ)፤ ጥላ ዝርዝሮችን ሊደብቅ ይችላል።"}]}]'::jsonb),
    (v_lesson_id, 5, 'Layer tinting (layer colouring)', 'የቀለም ንብርብር (Layer tinting)', 'palette',
     '[{"type":"paragraph","text":{"en":"Each **height zone** gets its own colour, starting from sea level (e.g. 0–500 m, 501–1000 m … above 3000 m).","am":"እያንዳንዱ **የከፍታ ቀጠና** ከባሕር ጠለል ጀምሮ የራሱ ቀለም ይሰጠዋል (ለምሳሌ 0–500 ሜ፣ 501–1000 ሜ … ከ3000 ሜ በላይ)።"}},{"type":"list","items":[{"en":"Does not show gradual changes of slope.","am":"የቁልቁለትን ቀስ በቀስ ለውጥ አያሳይም።"},{"en":"Colour edges suggest boundaries that do not exist.","am":"የቀለም ጠርዞች የሌሉ ድንበሮችን ያመለክታሉ።"},{"en":"Dark colours hide details; green may wrongly suggest vegetation.","am":"ጥቁር ቀለሞች ዝርዝሮችን ይደብቃሉ፤ አረንጓዴ በስሕተት ዕፅዋትን ሊያመለክት ይችላል።"}]},{"type":"keypoint","variant":"note","title":{"en":"Spelling","am":"አጻጻፍ"},"text":{"en":"Notes wrote \"colour taniniting\": the correct term is **layer tinting** (or layer colouring).","am":"ማስታወሻው «colour taniniting» ብሎ ጽፏል፤ ትክክለኛው ቃል **layer tinting** (ወይም layer colouring) ነው።"}}]'::jsonb),
    (v_lesson_id, 6, 'Formlines', 'ፎርምላይኖች (Formlines)', 'waves',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Formline","am":"ፎርምላይን (Formline)"},"text":{"en":"A **formline** is a broken (pecked) line joining points of **approximately** the same height.","am":"**ፎርምላይን** በ**ግምት** ተመሳሳይ ከፍታ ያላቸውን ነጥቦች የሚያገናኝ የተቆራረጠ መስመር ነው።"}},{"type":"paragraph","text":{"en":"Used where survey work is incomplete, and for sea depths.","am":"የቅየሳ ሥራ ባልተጠናቀቀበት ቦታና ለባሕር ጥልቀት ይጠቀማሉ።"}},{"type":"list","items":[{"en":"Not drawn at a fixed height interval.","am":"በቋሚ የከፍታ ክፍተት አይሳሉም።"},{"en":"Little or no reference to sea level; usually unnumbered.","am":"ከባሕር ጠለል ጋር ትንሽ ወይም ምንም ግንኙነት የለም፤ አብዛኛውን ጊዜ ቁጥር የላቸውም።"}]},{"type":"tip","title":{"en":"Order to remember","am":"የሚታወስ ቅደም ተከተል"},"text":{"en":"**\"People Hate Hot Layered Food\"** = Physiographic, Hachures, Hill shading, Layer tinting, Formlines.","am":"**«People Hate Hot Layered Food»** = Physiographic፣ Hachures፣ Hill shading፣ Layer tinting፣ Formlines።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Traditional Relief Methods', 'ፈተና፦ ባህላዊ የገጽታ ዘዴዎች', '10 questions, most in national-exam style.', '10 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'The method that uses short broken lines drawn in the direction water flows is:', 'ውኃ በሚፈስበት አቅጣጫ የሚሳሉ አጫጭር የተቆራረጡ መስመሮችን የሚጠቀመው ዘዴ፦',
     array['Contour lines', 'Hachures', 'Formlines', 'Layer tinting']::text[],
     array['የኮንቱር መስመሮች', 'ሃቹሮች', 'ፎርምላይኖች', 'የቀለም ንብርብር']::text[],
     1, null, '[]'::jsonb, null,
     'Hachures follow the direction of water flow.', 'ሃቹሮች የውኃ ፍሰትን አቅጣጫ ይከተላሉ።'),
    (v_quiz_id, 2, 'choice', false, 'The most common and most accurate method of showing relief is:', 'ገጽታን ለማሳየት በጣም የተለመደውና ትክክለኛው ዘዴ፦',
     array['Hill shading', 'Physiographic diagrams', 'Contour lines', 'Hachures']::text[],
     array['የኮረብታ ጥላ', 'የመልክዓ ምድር ሥዕሎች', 'የኮንቱር መስመሮች', 'ሃቹሮች']::text[],
     2, null, '[]'::jsonb, null,
     'Contour lines are the modern, accurate method.', 'የኮንቱር መስመሮች ዘመናዊውና ትክክለኛው ዘዴ ናቸው።'),
    (v_quiz_id, 3, 'choice', false, 'In hachures, lines drawn close together show:', 'በሃቹሮች ውስጥ የተቀራረቡ መስመሮች የሚያሳዩት፦',
     array['A gentle slope', 'A steep slope', 'A flat plain', 'A lake']::text[],
     array['ለስላሳ ቁልቁለት', 'ገደላማ ቁልቁለት', 'ጠፍጣፋ ሜዳ', 'ሐይቅ']::text[],
     1, null, '[]'::jsonb, null,
     'Close hachures = steep; wide = gentle.', 'የተቀራረቡ ሃቹሮች = ገደላማ፤ የተራራቁ = ለስላሳ።'),
    (v_quiz_id, 4, 'choice', false, 'Which is a limitation of hachures?', 'የሃቹሮች ድክመት የትኛው ነው?',
     array['They show exact heights', 'A plateau and a plain can be confused', 'They are very quick to draw', 'They use many colours']::text[],
     array['ትክክለኛ ከፍታ ያሳያሉ', 'አምባና ሜዳ ሊምታቱ ይችላሉ', 'ለመሳል በጣም ፈጣን ናቸው', 'ብዙ ቀለሞችን ይጠቀማሉ']::text[],
     1, null, '[]'::jsonb, null,
     'Flat areas are unshaded, so plateaus and plains look alike.', 'ጠፍጣፋ ቦታዎች ጥላ ስለሌላቸው አምባና ሜዳ ይመሳሰላሉ።'),
    (v_quiz_id, 5, 'choice', false, 'Hill shading assumes light coming from the:', 'የኮረብታ ጥላ ብርሃን ከየት እንደሚመጣ ያስባል?',
     array['South-east', 'North-west', 'Directly below', 'East only']::text[],
     array['ደቡብ ምሥራቅ', 'ሰሜን ምዕራብ', 'በቀጥታ ከታች', 'ከምሥራቅ ብቻ']::text[],
     1, null, '[]'::jsonb, null,
     'Oblique illumination from the north-west corner.', 'ከሰሜን ምዕራብ ማዕዘን የሚመጣ የዘመመ ብርሃን።'),
    (v_quiz_id, 6, 'choice', false, 'Broken lines that join points of APPROXIMATELY equal height are:', 'በግምት እኩል ከፍታ ያላቸውን ነጥቦች የሚያገናኙ የተቆራረጡ መስመሮች፦',
     array['Contour lines', 'Formlines', 'Hachures', 'Isobars']::text[],
     array['የኮንቱር መስመሮች', 'ፎርምላይኖች', 'ሃቹሮች', 'ኢሶባሮች']::text[],
     1, null, '[]'::jsonb, null,
     'Formlines are approximate; contour lines are exact and at a fixed interval.', 'ፎርምላይኖች ግምታዊ ናቸው፤ የኮንቱር መስመሮች ትክክለኛና በቋሚ ክፍተት ናቸው።'),
    (v_quiz_id, 7, 'choice', false, 'The basic difference between a contour line and a formline is that a formline:', 'በኮንቱር መስመርና በፎርምላይን መካከል ያለው መሠረታዊ ልዩነት ፎርምላይን፦',
     array['Is not drawn at a fixed interval and shows approximate height', 'Always has a number', 'Is more accurate', 'Shows only rivers']::text[],
     array['በቋሚ ክፍተት አይሳልም፣ ግምታዊ ከፍታ ያሳያል', 'ሁልጊዜ ቁጥር አለው', 'የበለጠ ትክክለኛ ነው', 'ወንዞችን ብቻ ያሳያል']::text[],
     0, null, '[]'::jsonb, null,
     'Module review question: formlines are approximate, unnumbered, not at a fixed interval.', 'የሞጁሉ የክለሳ ጥያቄ፦ ፎርምላይኖች ግምታዊ፣ ቁጥር የሌላቸውና በቋሚ ክፍተት ያልሆኑ ናቸው።'),
    (v_quiz_id, 8, 'choice', false, 'Showing relief by giving each height zone a different colour is:', 'እያንዳንዱን የከፍታ ቀጠና በተለያየ ቀለም በማሳየት ገጽታን ማሳየት፦',
     array['Layer tinting', 'Hill shading', 'Hachuring', 'Spot heights']::text[],
     array['የቀለም ንብርብር', 'የኮረብታ ጥላ', 'ሃቹር', 'የነጥብ ከፍታዎች']::text[],
     0, null, '[]'::jsonb, null,
     'Layer tinting (layer colouring).', 'የቀለም ንብርብር (Layer colouring)።'),
    (v_quiz_id, 9, 'choice', false, 'A limitation of layer tinting is that:', 'የቀለም ንብርብር ድክመቱ፦',
     array['Green may wrongly suggest vegetation', 'It shows every small slope change', 'It has no colours', 'It shows exact heights of every point']::text[],
     array['አረንጓዴ በስሕተት ዕፅዋትን ሊያመለክት ይችላል', 'እያንዳንዱን ትንሽ የቁልቁለት ለውጥ ያሳያል', 'ቀለም የለውም', 'የእያንዳንዱን ነጥብ ትክክለኛ ከፍታ ያሳያል']::text[],
     0, null, '[]'::jsonb, null,
     'Colours can create false impressions; it also hides gradual slope changes.', 'ቀለሞች የሐሰት ስሜት ሊፈጥሩ ይችላሉ፤ ቀስ በቀስ ያለውን የቁልቁለት ለውጥም ይደብቃል።'),
    (v_quiz_id, 10, 'choice', false, 'A side or oblique picture of the landscape drawn without scale is a:', 'ያለ መለኪያ ከጎን ወይም በዘመመ ማዕዘን የሚሳል የመልክዓ ምድር ሥዕል፦',
     array['Physiographic diagram', 'Trigonometrical point', 'Contour map', 'Benchmark']::text[],
     array['የመልክዓ ምድር ሥዕል', 'ትሪጎኖሜትሪካል ነጥብ', 'የኮንቱር ካርታ', 'ቤንችማርክ']::text[],
     0, null, '[]'::jsonb, null,
     'Physiographic diagrams are side/oblique pictures. A trigonometrical point is a surveyed height mark.', 'የመልክዓ ምድር ሥዕሎች የጎን/የዘመሙ ሥዕሎች ናቸው። ትሪጎኖሜትሪካል ነጥብ የተቀየሰ የከፍታ ምልክት ነው።');
end
$migration$;
