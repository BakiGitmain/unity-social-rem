-- Lesson 1.2.4 Marginal Information and Conventional Signs
-- geography / grade 9 / Unit One
-- Generated from content/lessons/geography/grade-9/unit-1/1-2-4.json by scripts/lesson-to-sql.mjs. Do not edit by hand.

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
  if exists (select 1 from public.lessons where unit_id = v_unit_id and code = '1.2.4') then
    raise exception 'Lesson 1.2.4 already exists in this unit';
  end if;
  insert into public.lessons (unit_id, code, slug, sort_order, title_en, title_am) values (v_unit_id, '1.2.4', '1-2-4', 11, '', '')
  returning id into v_lesson_id;
  update public.lessons set
    slug = '1-2-4', sort_order = 11, section_code = '1.2',
    section_title_en = 'Introduction to the Concept of Map-Reading', section_title_am = 'የካርታ ንባብ ጽንሰ ሐሳብ መግቢያ',
    title_en = 'Marginal Information and Conventional Signs', title_am = 'የኅዳግ መረጃና የተለመዱ ምልክቶች',
    summary_en = 'From the module (no class notes yet): the information printed in a map''s margins (title, date, author, scale, legend, north arrow, magnetic declination...) and the conventional signs and symbols all map-makers use.', summary_am = 'ከሞጁሉ (ገና የክፍል ማስታወሻ የለም)፦ በካርታ ኅዳግ ላይ የሚታተም መረጃ (ርዕስ፣ ቀን፣ አዘጋጅ፣ መለኪያ፣ መፍቻ፣ የሰሜን ቀስት፣ የማግኔት ልዩነት...) እና ሁሉም ካርታ ሠሪዎች የሚጠቀሙባቸው የተለመዱ ምልክቶች።',
    minutes = 7, main_topics = '[{"title":{"en":"Marginal information","am":"የኅዳግ መረጃ"},"points":[{"en":"Title, year, author, publisher, scale, legend, projection, north arrow, magnetic declination.","am":"ርዕስ፣ ዓመት፣ አዘጋጅ፣ አሳታሚ፣ መለኪያ፣ መፍቻ፣ ትንበያ፣ የሰሜን ቀስት፣ የማግኔት ልዩነት።"},{"en":"Age → year; symbols → legend; reduction → scale.","am":"ዕድሜ → ዓመት፤ ምልክቶች → መፍቻ፤ መቀነስ → መለኪያ።"}]},{"title":{"en":"Conventional signs","am":"የተለመዱ ምልክቶች"},"points":[{"en":"Agreed worldwide; uniform, easy to read, constant size.","am":"በዓለም ዙሪያ የተስማሙባቸው፤ ወጥ፣ ለማንበብ ቀላል፣ ቋሚ መጠን።"},{"en":"Towns = dots, water = blue, boundaries = dotted/solid lines.","am":"ከተሞች = ነጥቦች፣ ውኃ = ሰማያዊ፣ ድንበሮች = ነጠብጣብ/ሙሉ መስመሮች።"}]}]'::jsonb, glossary = '[{"term":{"en":"Marginal information","am":"የኅዳግ መረጃ"},"definition":{"en":"Information about a map printed in its margins.","am":"በካርታ ኅዳግ ላይ የሚታተም ስለ ካርታው ያለ መረጃ።"}},{"term":{"en":"Legend","am":"መፍቻ"},"definition":{"en":"The key that explains the signs and symbols on a map.","am":"በካርታ ላይ ያሉትን ምልክቶች የሚያብራራ ቁልፍ።"}},{"term":{"en":"Magnetic declination","am":"የማግኔት ልዩነት"},"definition":{"en":"The difference between magnetic north and true north.","am":"በማግኔታዊ ሰሜንና በእውነተኛ ሰሜን መካከል ያለው ልዩነት።"}},{"term":{"en":"Conventional signs","am":"የተለመዱ ምልክቶች"},"definition":{"en":"Signs and symbols agreed by map-makers worldwide.","am":"በዓለም ዙሪያ ባሉ ካርታ ሠሪዎች የተስማሙባቸው ምልክቶች።"}},{"term":{"en":"North arrow","am":"የሰሜን ቀስት"},"definition":{"en":"The arrow that shows the north direction on a map.","am":"በካርታ ላይ የሰሜን አቅጣጫን የሚያሳይ ቀስት።"}}]'::jsonb,
    homework = '[]'::jsonb, practice = '[]'::jsonb
  where id = v_lesson_id;

  insert into public.lesson_sections (lesson_id, sort_order, title_en, title_am, icon, blocks) values
    (v_lesson_id, 1, 'What is marginal information?', 'የኅዳግ መረጃ ምንድን ነው?', 'file-text',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Marginal information","am":"የኅዳግ መረጃ (Marginal information)"},"text":{"en":"**Marginal information** is information about the map printed in its **margins** (edges). It helps the reader use the map.","am":"**የኅዳግ መረጃ** ስለ ካርታው በ**ኅዳጎቹ** (ጠርዞቹ) ላይ የሚታተም መረጃ ነው። አንባቢው ካርታውን እንዲጠቀም ይረዳል።"}},{"type":"keypoint","variant":"note","title":{"en":"Source","am":"ምንጭ"},"text":{"en":"This lesson is built from the **remedial module** (§2.4–2.5); the class only wrote the heading so far.","am":"ይህ ትምህርት ከ**ማካካሻ ሞጁሉ** (§2.4–2.5) የተዘጋጀ ነው፤ ክፍሉ እስካሁን ርዕሱን ብቻ ጽፏል።"}}]'::jsonb),
    (v_lesson_id, 2, 'Marginal information (1)', 'የኅዳግ መረጃ (1)', 'book-text',
     '[{"type":"points","items":[{"icon":"file-text","title":{"en":"Title","am":"ርዕስ (Title)"},"text":{"en":"The map''s name, e.g. \"Soil Map\".","am":"የካርታው ስም፤ ለምሳሌ «የአፈር ካርታ»።"}},{"icon":"calendar-clock","title":{"en":"Year of publication","am":"የታተመበት ዓመት"},"text":{"en":"Tells how old the map is (is it up to date?).","am":"ካርታው ምን ያህል እንደቆየ ይነግራል (ወቅታዊ ነው?)።"}},{"icon":"pen-line","title":{"en":"Author","am":"አዘጋጅ (Author)"},"text":{"en":"Who prepared the map (copyright owner).","am":"ካርታውን ማን እንዳዘጋጀው (የቅጂ መብት ባለቤት)።"}},{"icon":"landmark","title":{"en":"Place of publication & publisher","am":"የታተመበት ቦታና አሳታሚ"},"text":{"en":"Where and by whom it was published.","am":"የት እና በማን እንደታተመ።"}}]}]'::jsonb),
    (v_lesson_id, 3, 'Marginal information (2)', 'የኅዳግ መረጃ (2)', 'compass',
     '[{"type":"points","items":[{"icon":"ruler","title":{"en":"Scale","am":"መለኪያ (Scale)"},"text":{"en":"The extent to which the area has been reduced.","am":"ቦታው ምን ያህል እንደተቀነሰ።"}},{"icon":"list-checks","title":{"en":"Legend / key","am":"መፍቻ (Legend / key)"},"text":{"en":"Explains the signs and symbols used.","am":"ጥቅም ላይ የዋሉትን ምልክቶች ያብራራል።"}},{"icon":"globe","title":{"en":"Type of projection","am":"የካርታ ትንበያ ዓይነት (Projection)"},"text":{"en":"The method used to draw the round earth flat.","am":"ክብ ምድርን ጠፍጣፋ አድርጎ ለመሳል የተጠቀመበት ዘዴ።"}},{"icon":"compass","title":{"en":"North arrow","am":"የሰሜን ቀስት (North arrow)"},"text":{"en":"Shows the north direction.","am":"የሰሜን አቅጣጫን ያሳያል።"}},{"icon":"target","title":{"en":"Magnetic declination","am":"የማግኔት ልዩነት (Magnetic declination)"},"text":{"en":"The difference between magnetic north and true north.","am":"በማግኔታዊ ሰሜንና በእውነተኛ ሰሜን መካከል ያለው ልዩነት።"}}]}]'::jsonb),
    (v_lesson_id, 4, 'Conventional signs and symbols', 'የተለመዱ ምልክቶች', 'map-pin',
     '[{"type":"keypoint","variant":"definition","title":{"en":"Conventional signs","am":"የተለመዱ ምልክቶች (Conventional signs)"},"text":{"en":"**Conventional signs and symbols** are agreed by map-makers all over the world, so they mean the same thing on every map.","am":"**የተለመዱ ምልክቶች** በዓለም ዙሪያ ባሉ ካርታ ሠሪዎች ስምምነት የተደረገባቸው ስለሆኑ በሁሉም ካርታዎች ላይ አንድ ዓይነት ትርጉም አላቸው።"}},{"type":"paragraph","text":{"en":"Good symbols are **uniform** throughout the map, **easy to read**, and keep a **constant size and orientation**.","am":"ጥሩ ምልክቶች በካርታው ሁሉ **ወጥ**፣ **ለማንበብ ቀላል** እና **ቋሚ መጠንና አቀማመጥ** ያላቸው ናቸው።"}},{"type":"table","headers":[{"en":"Feature","am":"ገጽታ"},{"en":"Usual symbol","am":"የተለመደ ምልክት"}],"rows":[[{"en":"Towns, cities","am":"ከተሞች"},{"en":"Dots or patches of shading","am":"ነጥቦች ወይም ጥላዎች"}],[{"en":"Rivers, lakes","am":"ወንዞች፣ ሐይቆች"},{"en":"Blue","am":"ሰማያዊ"}],[{"en":"Political boundaries","am":"የፖለቲካ ድንበሮች"},{"en":"Dotted or solid lines","am":"ነጠብጣብ ወይም ሙሉ መስመሮች"}],[{"en":"All-weather road","am":"የሁሉም ወቅት መንገድ"},{"en":"Red line","am":"ቀይ መስመር"}]]},{"type":"tip","title":{"en":"Read first","am":"መጀመሪያ አንብቡ"},"text":{"en":"Always look at the **legend/key** first: it explains every symbol.","am":"ሁልጊዜ መጀመሪያ **መፍቻውን** ተመልከቱ፤ እያንዳንዱን ምልክት ያብራራል።"}}]'::jsonb);

  insert into public.quizzes (lesson_id, title_en, title_am, description_en, description_am)
  values (v_lesson_id, 'Quiz: Marginal Information and Signs', 'ፈተና፦ የኅዳግ መረጃና ምልክቶች', '10 questions, most in national-exam style.', '10 ጥያቄዎች፣ አብዛኞቹ በብሔራዊ ፈተና ዓይነት።')
  returning id into v_quiz_id;

  insert into public.quiz_questions (quiz_id, sort_order, kind, needs_calculation, question_en, question_am, options_en, options_am, correct_index, answer, steps, guide, explanation_en, explanation_am) values
    (v_quiz_id, 1, 'choice', false, 'Which marginal information tells the extent of reduction of the mapped area?', 'የተሳለው ቦታ ምን ያህል እንደተቀነሰ የሚነግረው የኅዳግ መረጃ የትኛው ነው?',
     array['Title', 'Legend', 'Scale', 'North arrow']::text[],
     array['ርዕስ', 'መፍቻ', 'መለኪያ', 'የሰሜን ቀስት']::text[],
     2, null, '[]'::jsonb, null,
     'Scale shows how much the area has been reduced.', 'መለኪያ ቦታው ምን ያህል እንደተቀነሰ ያሳያል።'),
    (v_quiz_id, 2, 'choice', false, 'Which marginal information explains the signs and symbols on a map?', 'በካርታ ላይ ያሉትን ምልክቶች የሚያብራራው የኅዳግ መረጃ፦',
     array['Legend/key', 'Author', 'Year of publication', 'Projection']::text[],
     array['መፍቻ', 'አዘጋጅ', 'የታተመበት ዓመት', 'ትንበያ']::text[],
     0, null, '[]'::jsonb, null,
     'The legend (key) explains every symbol.', 'መፍቻው እያንዳንዱን ምልክት ያብራራል።'),
    (v_quiz_id, 3, 'choice', false, 'Which marginal information tells how old a map is?', 'ካርታው ምን ያህል እንደቆየ የሚነግረው የኅዳግ መረጃ፦',
     array['Scale', 'Year of publication', 'Title', 'Magnetic declination']::text[],
     array['መለኪያ', 'የታተመበት ዓመት', 'ርዕስ', 'የማግኔት ልዩነት']::text[],
     1, null, '[]'::jsonb, null,
     'The year shows whether the content may be out of date.', 'ዓመቱ ይዘቱ ጊዜው ያለፈበት ሊሆን እንደሚችል ያሳያል።'),
    (v_quiz_id, 4, 'choice', false, 'The difference between magnetic north and true north is called:', 'በማግኔታዊ ሰሜንና በእውነተኛ ሰሜን መካከል ያለው ልዩነት፦',
     array['Projection', 'Magnetic declination', 'Bearing', 'Legend']::text[],
     array['ትንበያ', 'የማግኔት ልዩነት', 'አቅጣጫ መለኪያ', 'መፍቻ']::text[],
     1, null, '[]'::jsonb, null,
     'Magnetic declination (variation).', 'የማግኔት ልዩነት (Variation)።'),
    (v_quiz_id, 5, 'choice', false, 'Which is NOT marginal information?', 'የኅዳግ መረጃ ያልሆነው የትኛው ነው?',
     array['Title', 'North arrow', 'A river drawn on the map', 'Scale']::text[],
     array['ርዕስ', 'የሰሜን ቀስት', 'በካርታው ላይ የተሳለ ወንዝ', 'መለኪያ']::text[],
     2, null, '[]'::jsonb, null,
     'A river is map content, not information in the margin.', 'ወንዝ የካርታው ይዘት ነው፣ በኅዳግ ላይ ያለ መረጃ አይደለም።'),
    (v_quiz_id, 6, 'choice', false, 'Conventional signs are signs that:', 'የተለመዱ ምልክቶች የሚባሉት፦',
     array['Each map-maker invents freely', 'Are agreed by map-makers worldwide', 'Are only used in Ethiopia', 'Show only height']::text[],
     array['እያንዳንዱ ካርታ ሠሪ በነፃነት የሚፈጥራቸው', 'በዓለም ዙሪያ ባሉ ካርታ ሠሪዎች የተስማሙባቸው', 'በኢትዮጵያ ብቻ የሚጠቀሙ', 'ከፍታን ብቻ የሚያሳዩ']::text[],
     1, null, '[]'::jsonb, null,
     'They mean the same thing on every map.', 'በሁሉም ካርታ ላይ አንድ ዓይነት ትርጉም አላቸው።'),
    (v_quiz_id, 7, 'choice', false, 'On most maps, rivers and lakes are shown in:', 'በአብዛኞቹ ካርታዎች ወንዞችና ሐይቆች የሚታዩት በ፦',
     array['Red', 'Blue', 'Black dots', 'Brown lines']::text[],
     array['ቀይ', 'ሰማያዊ', 'ጥቁር ነጥቦች', 'ቡናማ መስመሮች']::text[],
     1, null, '[]'::jsonb, null,
     'Water bodies are usually printed in blue.', 'የውኃ አካላት አብዛኛውን ጊዜ በሰማያዊ ይታተማሉ።'),
    (v_quiz_id, 8, 'choice', false, 'Which is a requirement of good map symbols?', 'የጥሩ የካርታ ምልክቶች መስፈርት የትኛው ነው?',
     array['They change size across the map', 'They are uniform and easy to read', 'They are different on every page', 'They hide information']::text[],
     array['በካርታው ላይ መጠናቸው ይለዋወጣል', 'ወጥና ለማንበብ ቀላል ናቸው', 'በእያንዳንዱ ገጽ የተለያዩ ናቸው', 'መረጃን ይደብቃሉ']::text[],
     1, null, '[]'::jsonb, null,
     'Symbols should be uniform, easy to read and of constant size.', 'ምልክቶች ወጥ፣ ለማንበብ ቀላልና ቋሚ መጠን ያላቸው መሆን አለባቸው።'),
    (v_quiz_id, 9, 'choice', false, 'The marginal information that shows the north direction is the:', 'የሰሜን አቅጣጫን የሚያሳየው የኅዳግ መረጃ፦',
     array['Legend', 'North arrow', 'Title', 'Publisher']::text[],
     array['መፍቻ', 'የሰሜን ቀስት', 'ርዕስ', 'አሳታሚ']::text[],
     1, null, '[]'::jsonb, null,
     'The north (orientation) arrow.', 'የሰሜን (አቅጣጫ) ቀስት።'),
    (v_quiz_id, 10, 'choice', false, '"Type of projection" tells the reader:', '«የትንበያ ዓይነት» ለአንባቢው የሚነግረው፦',
     array['The method used to draw the round earth on a flat map', 'The price of the map', 'Who owns the land', 'The weather']::text[],
     array['ክብ ምድርን በጠፍጣፋ ካርታ ላይ ለመሳል የተጠቀመበትን ዘዴ', 'የካርታውን ዋጋ', 'መሬቱ የማን እንደሆነ', 'የአየር ሁኔታውን']::text[],
     0, null, '[]'::jsonb, null,
     'Projection = how the curved earth is drawn flat.', 'ትንበያ = ጠማማው ምድር እንዴት ጠፍጣፋ ሆኖ እንደተሳለ።');
end
$migration$;
