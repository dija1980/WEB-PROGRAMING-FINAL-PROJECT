USE gcean_final;
SET NAMES utf8mb4;
START TRANSACTION;
INSERT INTO resources(title,category,body) SELECT 'Understanding puberty','Health and Body Education','What is it?
Puberty is the time when a child’s body gradually develops toward adulthood. Hormones are chemical messages that guide these changes.

Understanding the topic
Breasts often start developing between ages 8 and 13. Hair grows under the arms and around the genitals; sweat, acne and growth spurts may occur. Periods often begin about two to three years after breast development starts.

Step-by-step practical guidance
Wear comfortable clothes, wash gently and change sweaty clothes. Keep a calendar of changes if useful. Ask a trusted adult for supplies before your first period.

When to seek help / next steps
Speak to a clinician if breast development begins before 8, has not begun by 13, or periods have not started by 15. Severe pain or distress deserves help.

Practice and reflection
Name three normal changes and identify an adult you could ask for help.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Understanding puberty');
UPDATE resources SET body='What is it?
Puberty is the time when a child’s body gradually develops toward adulthood. Hormones are chemical messages that guide these changes.

Understanding the topic
Breasts often start developing between ages 8 and 13. Hair grows under the arms and around the genitals; sweat, acne and growth spurts may occur. Periods often begin about two to three years after breast development starts.

Step-by-step practical guidance
Wear comfortable clothes, wash gently and change sweaty clothes. Keep a calendar of changes if useful. Ask a trusted adult for supplies before your first period.

When to seek help / next steps
Speak to a clinician if breast development begins before 8, has not begun by 13, or periods have not started by 15. Severe pain or distress deserves help.

Practice and reflection
Name three normal changes and identify an adult you could ask for help.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.',category='Health and Body Education' WHERE title='Understanding puberty';
INSERT INTO resources(title,category,body) SELECT 'Menstruation and menstrual hygiene','Health and Body Education','What is it?
Menstruation is bleeding from the uterus through the vagina when its lining sheds. It is a normal part of the menstrual cycle.

Understanding the topic
A cycle starts on the first day of bleeding. Early cycles may be irregular; bleeding commonly lasts two to seven days. Cramps can happen as the uterus contracts.

Step-by-step practical guidance
Wash your hands, place a clean pad in your underwear, change it every few hours or when full, wrap and dispose of it safely, then wash your hands. Track dates on a calendar.

When to seek help / next steps
Seek care for bleeding lasting over seven days, soaking pads every hour for several hours, severe pain or dizziness. Fainting or severe bleeding needs urgent help.

Practice and reflection
Make a period kit with pads, spare underwear and a disposal bag.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Menstruation and menstrual hygiene');
UPDATE resources SET body='What is it?
Menstruation is bleeding from the uterus through the vagina when its lining sheds. It is a normal part of the menstrual cycle.

Understanding the topic
A cycle starts on the first day of bleeding. Early cycles may be irregular; bleeding commonly lasts two to seven days. Cramps can happen as the uterus contracts.

Step-by-step practical guidance
Wash your hands, place a clean pad in your underwear, change it every few hours or when full, wrap and dispose of it safely, then wash your hands. Track dates on a calendar.

When to seek help / next steps
Seek care for bleeding lasting over seven days, soaking pads every hour for several hours, severe pain or dizziness. Fainting or severe bleeding needs urgent help.

Practice and reflection
Make a period kit with pads, spare underwear and a disposal bag.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.',category='Health and Body Education' WHERE title='Menstruation and menstrual hygiene';
INSERT INTO resources(title,category,body) SELECT 'Vaginal discharge and reproductive anatomy','Health and Body Education','What is it?
Vaginal discharge is fluid from the vagina and cervix. It helps keep the vagina moist and healthy. It is not necessarily a sign of illness or sexual activity.

Understanding the topic
Hormones during puberty and the menstrual cycle change the amount and texture. Clear or milky white discharge without strong smell, pain or itching is often normal. Pale yellow marks after drying may be normal. Green, grey or strong yellow discharge, especially with smell or irritation, needs medical assessment. Brown can be old period blood; unexpected pink or bloody discharge should be checked. Colour alone cannot diagnose an infection.

Step-by-step practical guidance
Wash only the external genital area (vulva) gently, change damp underwear, avoid scented products and never wash inside the vagina. Do not use medicines based only on colour.

When to seek help / next steps
Seek medical advice for new unpleasant smell, itching, burning, pain when urinating or unexpected bleeding. Fever with pelvic pain, severe pain or heavy bleeding requires urgent care.

Practice and reflection
Explain why normal discharge is not dirty and identify two signs that warrant medical advice.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Vaginal discharge and reproductive anatomy');
UPDATE resources SET body='What is it?
Vaginal discharge is fluid from the vagina and cervix. It helps keep the vagina moist and healthy. It is not necessarily a sign of illness or sexual activity.

Understanding the topic
Hormones during puberty and the menstrual cycle change the amount and texture. Clear or milky white discharge without strong smell, pain or itching is often normal. Pale yellow marks after drying may be normal. Green, grey or strong yellow discharge, especially with smell or irritation, needs medical assessment. Brown can be old period blood; unexpected pink or bloody discharge should be checked. Colour alone cannot diagnose an infection.

Step-by-step practical guidance
Wash only the external genital area (vulva) gently, change damp underwear, avoid scented products and never wash inside the vagina. Do not use medicines based only on colour.

When to seek help / next steps
Seek medical advice for new unpleasant smell, itching, burning, pain when urinating or unexpected bleeding. Fever with pelvic pain, severe pain or heavy bleeding requires urgent care.

Practice and reflection
Explain why normal discharge is not dirty and identify two signs that warrant medical advice.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.',category='Health and Body Education' WHERE title='Vaginal discharge and reproductive anatomy';
INSERT INTO resources(title,category,body) SELECT 'Sexual and reproductive health','Health and Body Education','What is it?
Sexual and reproductive health means understanding your body, reproduction, consent and ways to stay healthy.

Understanding the topic
The uterus is where a pregnancy can develop; ovaries release eggs. Pregnancy can occur when sperm fertilises an egg. Sexually transmitted infections can occur without symptoms. Condoms reduce pregnancy and STI risk but do not eliminate it. Consent must be freely given and can be withdrawn.

Step-by-step practical guidance
Learn the correct names of body parts, respect boundaries, and ask a qualified healthcare worker about contraception, testing and prevention. You never owe anyone sexual contact.

When to seek help / next steps
After unwanted sexual contact or possible exposure to an infection, seek prompt medical care and trusted support. Do not rely on online diagnosis.

Practice and reflection
Identify a trusted adult or health service and practise saying no to unwanted pressure.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Sexual and reproductive health');
UPDATE resources SET body='What is it?
Sexual and reproductive health means understanding your body, reproduction, consent and ways to stay healthy.

Understanding the topic
The uterus is where a pregnancy can develop; ovaries release eggs. Pregnancy can occur when sperm fertilises an egg. Sexually transmitted infections can occur without symptoms. Condoms reduce pregnancy and STI risk but do not eliminate it. Consent must be freely given and can be withdrawn.

Step-by-step practical guidance
Learn the correct names of body parts, respect boundaries, and ask a qualified healthcare worker about contraception, testing and prevention. You never owe anyone sexual contact.

When to seek help / next steps
After unwanted sexual contact or possible exposure to an infection, seek prompt medical care and trusted support. Do not rely on online diagnosis.

Practice and reflection
Identify a trusted adult or health service and practise saying no to unwanted pressure.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.',category='Health and Body Education' WHERE title='Sexual and reproductive health';
INSERT INTO resources(title,category,body) SELECT 'Personal hygiene','Health and Body Education','What is it?
Personal hygiene means caring for your body to stay comfortable and reduce infection risk.

Understanding the topic
Sweat and skin oils increase during puberty. The vulva is external; the vagina cleans itself naturally. Hygiene does not mean removing normal discharge or changing skin colour.

Step-by-step practical guidance
Wash hands with soap, bathe regularly, change underwear daily, brush teeth twice daily and use clean menstrual products. Avoid harsh intimate soaps.

When to seek help / next steps
Persistent rash, pain, itching or unusual smell deserves medical advice.

Practice and reflection
Create a simple morning and evening hygiene checklist.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Personal hygiene');
UPDATE resources SET body='What is it?
Personal hygiene means caring for your body to stay comfortable and reduce infection risk.

Understanding the topic
Sweat and skin oils increase during puberty. The vulva is external; the vagina cleans itself naturally. Hygiene does not mean removing normal discharge or changing skin colour.

Step-by-step practical guidance
Wash hands with soap, bathe regularly, change underwear daily, brush teeth twice daily and use clean menstrual products. Avoid harsh intimate soaps.

When to seek help / next steps
Persistent rash, pain, itching or unusual smell deserves medical advice.

Practice and reflection
Create a simple morning and evening hygiene checklist.

Further reading: https://www.nhs.uk/conditions/ and https://www.who.int/health-topics/adolescent-health. Educational information, not a diagnosis.',category='Health and Body Education' WHERE title='Personal hygiene';
INSERT INTO resources(title,category,body) SELECT 'Building self-confidence','Mental and Emotional Wellbeing','What is it?
Confidence means trusting your ability to learn, not believing you must be perfect.

Understanding the topic
Skills grow through practice; compare your progress with your own earlier work.

Step-by-step practical guidance
Choose a small goal, practise for ten minutes, record one improvement and ask for constructive feedback.

When to seek help / next steps
If fear prevents everyday activities, speak with a trusted adult or counsellor.

Practice and reflection
Write three strengths and one achievable goal.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Building self-confidence');
UPDATE resources SET body='What is it?
Confidence means trusting your ability to learn, not believing you must be perfect.

Understanding the topic
Skills grow through practice; compare your progress with your own earlier work.

Step-by-step practical guidance
Choose a small goal, practise for ten minutes, record one improvement and ask for constructive feedback.

When to seek help / next steps
If fear prevents everyday activities, speak with a trusted adult or counsellor.

Practice and reflection
Write three strengths and one achievable goal.',category='Mental and Emotional Wellbeing' WHERE title='Building self-confidence';
INSERT INTO resources(title,category,body) SELECT 'Managing stress','Mental and Emotional Wellbeing','What is it?
Stress is the body’s response to demands or worries.

Understanding the topic
It can affect sleep, concentration and mood. A little stress can motivate; prolonged stress can overwhelm.

Step-by-step practical guidance
List tasks, choose one small action, take a short break, breathe slowly and maintain regular sleep and meals.

When to seek help / next steps
If distress persists or you feel unsafe, seek trusted adult or professional support.

Practice and reflection
Make a plan for a stressful school day.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Managing stress');
UPDATE resources SET body='What is it?
Stress is the body’s response to demands or worries.

Understanding the topic
It can affect sleep, concentration and mood. A little stress can motivate; prolonged stress can overwhelm.

Step-by-step practical guidance
List tasks, choose one small action, take a short break, breathe slowly and maintain regular sleep and meals.

When to seek help / next steps
If distress persists or you feel unsafe, seek trusted adult or professional support.

Practice and reflection
Make a plan for a stressful school day.',category='Mental and Emotional Wellbeing' WHERE title='Managing stress';
INSERT INTO resources(title,category,body) SELECT 'Body positivity','Mental and Emotional Wellbeing','What is it?
Body positivity means respecting your body regardless of appearance.

Understanding the topic
Bodies develop at different rates and online images may be edited. Your worth is not determined by size or skin colour.

Step-by-step practical guidance
Notice negative self-talk, replace it with a neutral statement and choose accounts that support wellbeing.

When to seek help / next steps
Seek help if body worries affect eating, sleep or daily life.

Practice and reflection
Write three things your body helps you do.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Body positivity');
UPDATE resources SET body='What is it?
Body positivity means respecting your body regardless of appearance.

Understanding the topic
Bodies develop at different rates and online images may be edited. Your worth is not determined by size or skin colour.

Step-by-step practical guidance
Notice negative self-talk, replace it with a neutral statement and choose accounts that support wellbeing.

When to seek help / next steps
Seek help if body worries affect eating, sleep or daily life.

Practice and reflection
Write three things your body helps you do.',category='Mental and Emotional Wellbeing' WHERE title='Body positivity';
INSERT INTO resources(title,category,body) SELECT 'Emotional intelligence','Mental and Emotional Wellbeing','What is it?
Emotional intelligence means recognising emotions and responding thoughtfully.

Understanding the topic
Feelings provide information but do not require immediate action.

Step-by-step practical guidance
Name the feeling, identify its trigger, pause, choose a respectful response and reflect afterwards.

When to seek help / next steps
Ask for support when emotions feel unmanageable.

Practice and reflection
Practise responding calmly to a disagreement.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Emotional intelligence');
UPDATE resources SET body='What is it?
Emotional intelligence means recognising emotions and responding thoughtfully.

Understanding the topic
Feelings provide information but do not require immediate action.

Step-by-step practical guidance
Name the feeling, identify its trigger, pause, choose a respectful response and reflect afterwards.

When to seek help / next steps
Ask for support when emotions feel unmanageable.

Practice and reflection
Practise responding calmly to a disagreement.',category='Mental and Emotional Wellbeing' WHERE title='Emotional intelligence';
INSERT INTO resources(title,category,body) SELECT 'Healthy friendships','Mental and Emotional Wellbeing','What is it?
Healthy friendships involve respect, trust and mutual support.

Understanding the topic
Friends can disagree without insults, threats or pressure.

Step-by-step practical guidance
Communicate boundaries, listen, apologise when appropriate and seek other support if a friendship becomes controlling.

When to seek help / next steps
Tell a trusted adult about threats or bullying.

Practice and reflection
Describe two signs of a supportive friendship.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Healthy friendships');
UPDATE resources SET body='What is it?
Healthy friendships involve respect, trust and mutual support.

Understanding the topic
Friends can disagree without insults, threats or pressure.

Step-by-step practical guidance
Communicate boundaries, listen, apologise when appropriate and seek other support if a friendship becomes controlling.

When to seek help / next steps
Tell a trusted adult about threats or bullying.

Practice and reflection
Describe two signs of a supportive friendship.',category='Mental and Emotional Wellbeing' WHERE title='Healthy friendships';
INSERT INTO resources(title,category,body) SELECT 'Right to education','Girls’ Rights and Personal Safety','What is it?
Education is a right, not a reward.

Understanding the topic
Barriers include costs, discrimination and unsafe travel.

Step-by-step practical guidance
Identify a barrier, discuss it with a teacher, list possible support and make a realistic plan.

When to seek help / next steps
Ask school staff or trusted adults about local support.

Practice and reflection
Write a plan to help a classmate stay in school.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Right to education');
UPDATE resources SET body='What is it?
Education is a right, not a reward.

Understanding the topic
Barriers include costs, discrimination and unsafe travel.

Step-by-step practical guidance
Identify a barrier, discuss it with a teacher, list possible support and make a realistic plan.

When to seek help / next steps
Ask school staff or trusted adults about local support.

Practice and reflection
Write a plan to help a classmate stay in school.',category='Girls’ Rights and Personal Safety' WHERE title='Right to education';
INSERT INTO resources(title,category,body) SELECT 'Gender equality','Girls’ Rights and Personal Safety','What is it?
Gender equality means equal dignity, rights and opportunities.

Understanding the topic
Stereotypes can limit choices in school, work and leadership.

Step-by-step practical guidance
Identify a stereotype, question its evidence, share responsibilities fairly and support equal participation.

When to seek help / next steps
Report discrimination through safe school channels.

Practice and reflection
Give an example of fair participation.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Gender equality');
UPDATE resources SET body='What is it?
Gender equality means equal dignity, rights and opportunities.

Understanding the topic
Stereotypes can limit choices in school, work and leadership.

Step-by-step practical guidance
Identify a stereotype, question its evidence, share responsibilities fairly and support equal participation.

When to seek help / next steps
Report discrimination through safe school channels.

Practice and reflection
Give an example of fair participation.',category='Girls’ Rights and Personal Safety' WHERE title='Gender equality';
INSERT INTO resources(title,category,body) SELECT 'Consent and boundaries','Girls’ Rights and Personal Safety','What is it?
Consent is freely given agreement.

Understanding the topic
Silence, fear, pressure or inability to agree are not consent. Agreement can be withdrawn.

Step-by-step practical guidance
Ask clearly, listen, respect no, stop when someone changes their mind and seek support if pressured.

When to seek help / next steps
Tell a trusted adult if someone violates your boundaries.

Practice and reflection
Practise a respectful boundary statement.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Consent and boundaries');
UPDATE resources SET body='What is it?
Consent is freely given agreement.

Understanding the topic
Silence, fear, pressure or inability to agree are not consent. Agreement can be withdrawn.

Step-by-step practical guidance
Ask clearly, listen, respect no, stop when someone changes their mind and seek support if pressured.

When to seek help / next steps
Tell a trusted adult if someone violates your boundaries.

Practice and reflection
Practise a respectful boundary statement.',category='Girls’ Rights and Personal Safety' WHERE title='Consent and boundaries';
INSERT INTO resources(title,category,body) SELECT 'Recognising abuse and seeking help','Girls’ Rights and Personal Safety','What is it?
Abuse is behaviour that harms or controls another person.

Understanding the topic
It may be physical, emotional, sexual or online; it is never justified by affection.

Step-by-step practical guidance
Move to safety if possible, tell a trusted adult, and seek medical or safeguarding support. Do not confront a dangerous person alone.

When to seek help / next steps
Immediate danger requires urgent local assistance.

Practice and reflection
Identify two safe adults you can contact.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Recognising abuse and seeking help');
UPDATE resources SET body='What is it?
Abuse is behaviour that harms or controls another person.

Understanding the topic
It may be physical, emotional, sexual or online; it is never justified by affection.

Step-by-step practical guidance
Move to safety if possible, tell a trusted adult, and seek medical or safeguarding support. Do not confront a dangerous person alone.

When to seek help / next steps
Immediate danger requires urgent local assistance.

Practice and reflection
Identify two safe adults you can contact.',category='Girls’ Rights and Personal Safety' WHERE title='Recognising abuse and seeking help';
INSERT INTO resources(title,category,body) SELECT 'Online safety','Girls’ Rights and Personal Safety','What is it?
Online safety protects your identity and wellbeing.

Understanding the topic
Scammers may impersonate friends or request private images.

Step-by-step practical guidance
Use unique passwords, enable two-factor authentication, check links, block suspicious accounts and report threats.

When to seek help / next steps
Tell a trusted adult if someone pressures or threatens you online.

Practice and reflection
Review your privacy settings without sharing passwords.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Online safety');
UPDATE resources SET body='What is it?
Online safety protects your identity and wellbeing.

Understanding the topic
Scammers may impersonate friends or request private images.

Step-by-step practical guidance
Use unique passwords, enable two-factor authentication, check links, block suspicious accounts and report threats.

When to seek help / next steps
Tell a trusted adult if someone pressures or threatens you online.

Practice and reflection
Review your privacy settings without sharing passwords.',category='Girls’ Rights and Personal Safety' WHERE title='Online safety';
INSERT INTO resources(title,category,body) SELECT 'Effective study techniques','Academic and Career Development','What is it?
Effective study means actively remembering and applying information.

Understanding the topic
Retrieval practice and spaced review are more useful than repeatedly reading alone.

Step-by-step practical guidance
Choose a topic, close the book, write what you remember, check errors and review again tomorrow.

When to seek help / next steps
Ask a teacher about concepts you cannot explain.

Practice and reflection
Create five practice questions.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Effective study techniques');
UPDATE resources SET body='What is it?
Effective study means actively remembering and applying information.

Understanding the topic
Retrieval practice and spaced review are more useful than repeatedly reading alone.

Step-by-step practical guidance
Choose a topic, close the book, write what you remember, check errors and review again tomorrow.

When to seek help / next steps
Ask a teacher about concepts you cannot explain.

Practice and reflection
Create five practice questions.',category='Academic and Career Development' WHERE title='Effective study techniques';
INSERT INTO resources(title,category,body) SELECT 'Career planning','Academic and Career Development','What is it?
Career planning connects interests and skills to possible work.

Understanding the topic
Different careers require different training and qualifications.

Step-by-step practical guidance
List interests, research three roles, compare entry requirements and plan one skill to practise.

When to seek help / next steps
Ask a career adviser or teacher to check your plan.

Practice and reflection
Compare two careers in a table.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Career planning');
UPDATE resources SET body='What is it?
Career planning connects interests and skills to possible work.

Understanding the topic
Different careers require different training and qualifications.

Step-by-step practical guidance
List interests, research three roles, compare entry requirements and plan one skill to practise.

When to seek help / next steps
Ask a career adviser or teacher to check your plan.

Practice and reflection
Compare two careers in a table.',category='Academic and Career Development' WHERE title='Career planning';
INSERT INTO resources(title,category,body) SELECT 'Scholarship awareness','Academic and Career Development','What is it?
A scholarship helps pay for education.

Understanding the topic
Eligibility, deadlines and required documents vary.

Step-by-step practical guidance
Find an official provider, check eligibility, gather documents, draft an application and submit before the deadline.

When to seek help / next steps
Avoid offers demanding suspicious fees or passwords.

Practice and reflection
Create a scholarship checklist.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Scholarship awareness');
UPDATE resources SET body='What is it?
A scholarship helps pay for education.

Understanding the topic
Eligibility, deadlines and required documents vary.

Step-by-step practical guidance
Find an official provider, check eligibility, gather documents, draft an application and submit before the deadline.

When to seek help / next steps
Avoid offers demanding suspicious fees or passwords.

Practice and reflection
Create a scholarship checklist.',category='Academic and Career Development' WHERE title='Scholarship awareness';
INSERT INTO resources(title,category,body) SELECT 'Time management','Academic and Career Development','What is it?
Time management means planning how to use available hours.

Understanding the topic
Priorities and realistic breaks help prevent overload.

Step-by-step practical guidance
List tasks, estimate duration, choose priorities, schedule blocks and review at night.

When to seek help / next steps
Adjust your plan when unexpected tasks arise.

Practice and reflection
Build a one-day timetable.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Time management');
UPDATE resources SET body='What is it?
Time management means planning how to use available hours.

Understanding the topic
Priorities and realistic breaks help prevent overload.

Step-by-step practical guidance
List tasks, estimate duration, choose priorities, schedule blocks and review at night.

When to seek help / next steps
Adjust your plan when unexpected tasks arise.

Practice and reflection
Build a one-day timetable.',category='Academic and Career Development' WHERE title='Time management';
INSERT INTO resources(title,category,body) SELECT 'Examination preparation','Academic and Career Development','What is it?
Exam preparation combines revision and practice.

Understanding the topic
Past questions reveal common formats but do not guarantee future questions.

Step-by-step practical guidance
Review the syllabus, practise timed questions, mark answers, revisit mistakes and sleep adequately.

When to seek help / next steps
Ask a lecturer about unclear marking criteria.

Practice and reflection
Complete one timed practice question.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Examination preparation');
UPDATE resources SET body='What is it?
Exam preparation combines revision and practice.

Understanding the topic
Past questions reveal common formats but do not guarantee future questions.

Step-by-step practical guidance
Review the syllabus, practise timed questions, mark answers, revisit mistakes and sleep adequately.

When to seek help / next steps
Ask a lecturer about unclear marking criteria.

Practice and reflection
Complete one timed practice question.',category='Academic and Career Development' WHERE title='Examination preparation';
INSERT INTO resources(title,category,body) SELECT 'Introduction to computers','Technology and Digital Literacy','What is it?
A computer processes input into useful output.

Understanding the topic
Hardware includes keyboard, processor and storage; software includes operating systems and applications.

Step-by-step practical guidance
Open a text editor, type a sentence, save it in a named folder, close it and reopen it.

When to seek help / next steps
Back up important files and avoid unknown downloads.

Practice and reflection
Create a folder with two organised documents.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Introduction to computers');
UPDATE resources SET body='What is it?
A computer processes input into useful output.

Understanding the topic
Hardware includes keyboard, processor and storage; software includes operating systems and applications.

Step-by-step practical guidance
Open a text editor, type a sentence, save it in a named folder, close it and reopen it.

When to seek help / next steps
Back up important files and avoid unknown downloads.

Practice and reflection
Create a folder with two organised documents.',category='Technology and Digital Literacy' WHERE title='Introduction to computers';
INSERT INTO resources(title,category,body) SELECT 'HTML and CSS','Technology and Digital Literacy','What is it?
HTML means HyperText Markup Language. It structures webpages; CSS controls appearance.

Understanding the topic
Elements use tags: <h1> for headings, <p> for paragraphs, <a> for links and <img> for images with alt text. The head contains metadata; the body contains visible content.

Step-by-step practical guidance
1. Open VS Code.
2. Create index.html.
3. Type the example below.
4. Save the file.
5. Open it in your browser.
6. Change the heading and refresh.

<!DOCTYPE html>
<html lang="en">
<head><title>My first page</title></head>
<body>
<h1>Welcome</h1>
<p>I am learning HTML.</p>
<a href="https://example.com">Example link</a>
</body>
</html>

To style it, add <style>body { font-family: Arial; color: purple; }</style> inside head.

When to seek help / next steps
If the page shows code instead of rendering, check that the filename ends in .html rather than .txt.

Practice and reflection
Create a page with a heading, two paragraphs and a link.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='HTML and CSS');
UPDATE resources SET body='What is it?
HTML means HyperText Markup Language. It structures webpages; CSS controls appearance.

Understanding the topic
Elements use tags: <h1> for headings, <p> for paragraphs, <a> for links and <img> for images with alt text. The head contains metadata; the body contains visible content.

Step-by-step practical guidance
1. Open VS Code.
2. Create index.html.
3. Type the example below.
4. Save the file.
5. Open it in your browser.
6. Change the heading and refresh.

<!DOCTYPE html>
<html lang="en">
<head><title>My first page</title></head>
<body>
<h1>Welcome</h1>
<p>I am learning HTML.</p>
<a href="https://example.com">Example link</a>
</body>
</html>

To style it, add <style>body { font-family: Arial; color: purple; }</style> inside head.

When to seek help / next steps
If the page shows code instead of rendering, check that the filename ends in .html rather than .txt.

Practice and reflection
Create a page with a heading, two paragraphs and a link.',category='Technology and Digital Literacy' WHERE title='HTML and CSS';
INSERT INTO resources(title,category,body) SELECT 'Internet literacy','Technology and Digital Literacy','What is it?
The internet connects computers; the web is a service accessed through browsers.

Understanding the topic
A URL identifies a resource. Search results are not automatically reliable.

Step-by-step practical guidance
Search a specific question, open an authoritative source, check author and date, compare another source and record the link.

When to seek help / next steps
Avoid suspicious downloads and requests for personal information.

Practice and reflection
Compare two sources about a school topic.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Internet literacy');
UPDATE resources SET body='What is it?
The internet connects computers; the web is a service accessed through browsers.

Understanding the topic
A URL identifies a resource. Search results are not automatically reliable.

Step-by-step practical guidance
Search a specific question, open an authoritative source, check author and date, compare another source and record the link.

When to seek help / next steps
Avoid suspicious downloads and requests for personal information.

Practice and reflection
Compare two sources about a school topic.',category='Technology and Digital Literacy' WHERE title='Internet literacy';
INSERT INTO resources(title,category,body) SELECT 'Introduction to programming','Technology and Digital Literacy','What is it?
Programming means writing instructions a computer can execute.

Understanding the topic
Variables store values, conditions choose actions and loops repeat actions.

Step-by-step practical guidance
Open a browser console or a JavaScript file and try: let score = 75; if (score >= 50) { console.log("Pass"); } Change score to 40 and observe.

When to seek help / next steps
Check spelling, brackets and error messages when code fails.

Practice and reflection
Write a condition that checks whether a number is positive.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Introduction to programming');
UPDATE resources SET body='What is it?
Programming means writing instructions a computer can execute.

Understanding the topic
Variables store values, conditions choose actions and loops repeat actions.

Step-by-step practical guidance
Open a browser console or a JavaScript file and try: let score = 75; if (score >= 50) { console.log("Pass"); } Change score to 40 and observe.

When to seek help / next steps
Check spelling, brackets and error messages when code fails.

Practice and reflection
Write a condition that checks whether a number is positive.',category='Technology and Digital Literacy' WHERE title='Introduction to programming';
INSERT INTO resources(title,category,body) SELECT 'Digital communication','Technology and Digital Literacy','What is it?
Digital communication means sharing information through electronic tools.

Understanding the topic
A clear subject, respectful tone and appropriate recipient make messages effective.

Step-by-step practical guidance
Write a subject, greeting, purpose, requested action and closing; proofread before sending.

When to seek help / next steps
Do not share private information in public groups.

Practice and reflection
Draft an email requesting study guidance.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Digital communication');
UPDATE resources SET body='What is it?
Digital communication means sharing information through electronic tools.

Understanding the topic
A clear subject, respectful tone and appropriate recipient make messages effective.

Step-by-step practical guidance
Write a subject, greeting, purpose, requested action and closing; proofread before sending.

When to seek help / next steps
Do not share private information in public groups.

Practice and reflection
Draft an email requesting study guidance.',category='Technology and Digital Literacy' WHERE title='Digital communication';
INSERT INTO resources(title,category,body) SELECT 'Public speaking','Leadership and Life Skills','What is it?
Public speaking means communicating ideas to an audience.

Understanding the topic
A strong speech has an opening, main points and conclusion.

Step-by-step practical guidance
Choose a message, outline three points, rehearse aloud, time yourself and speak clearly.

When to seek help / next steps
Ask for feedback on clarity rather than perfection.

Practice and reflection
Deliver a one-minute talk about education.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Public speaking');
UPDATE resources SET body='What is it?
Public speaking means communicating ideas to an audience.

Understanding the topic
A strong speech has an opening, main points and conclusion.

Step-by-step practical guidance
Choose a message, outline three points, rehearse aloud, time yourself and speak clearly.

When to seek help / next steps
Ask for feedback on clarity rather than perfection.

Practice and reflection
Deliver a one-minute talk about education.',category='Leadership and Life Skills' WHERE title='Public speaking';
INSERT INTO resources(title,category,body) SELECT 'Financial literacy','Leadership and Life Skills','What is it?
Financial literacy means understanding how to manage money.

Understanding the topic
Income is money received; expenses are money spent; savings are money set aside.

Step-by-step practical guidance
List income, separate needs from wants, subtract expenses, choose a savings goal and review weekly.

When to seek help / next steps
Avoid sharing PINs or accepting suspicious loan offers.

Practice and reflection
Make a budget using 100 leones of example income.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Financial literacy');
UPDATE resources SET body='What is it?
Financial literacy means understanding how to manage money.

Understanding the topic
Income is money received; expenses are money spent; savings are money set aside.

Step-by-step practical guidance
List income, separate needs from wants, subtract expenses, choose a savings goal and review weekly.

When to seek help / next steps
Avoid sharing PINs or accepting suspicious loan offers.

Practice and reflection
Make a budget using 100 leones of example income.',category='Leadership and Life Skills' WHERE title='Financial literacy';
INSERT INTO resources(title,category,body) SELECT 'Decision-making','Leadership and Life Skills','What is it?
Decision-making means choosing between options thoughtfully.

Understanding the topic
Consider benefits, risks, values and consequences.

Step-by-step practical guidance
Define the problem, list options, compare consequences, consult trusted people and review the decision.

When to seek help / next steps
Seek help for decisions involving safety or health.

Practice and reflection
Compare two ways to spend study time.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Decision-making');
UPDATE resources SET body='What is it?
Decision-making means choosing between options thoughtfully.

Understanding the topic
Consider benefits, risks, values and consequences.

Step-by-step practical guidance
Define the problem, list options, compare consequences, consult trusted people and review the decision.

When to seek help / next steps
Seek help for decisions involving safety or health.

Practice and reflection
Compare two ways to spend study time.',category='Leadership and Life Skills' WHERE title='Decision-making';
INSERT INTO resources(title,category,body) SELECT 'Entrepreneurship','Leadership and Life Skills','What is it?
Entrepreneurship means creating a product or service that meets a need.

Understanding the topic
A business needs customers, costs, pricing and a way to deliver value.

Step-by-step practical guidance
Identify a local need, interview potential customers, estimate costs, test a small solution and record feedback.

When to seek help / next steps
Avoid borrowing money without understanding repayment.

Practice and reflection
Sketch a simple business plan.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Entrepreneurship');
UPDATE resources SET body='What is it?
Entrepreneurship means creating a product or service that meets a need.

Understanding the topic
A business needs customers, costs, pricing and a way to deliver value.

Step-by-step practical guidance
Identify a local need, interview potential customers, estimate costs, test a small solution and record feedback.

When to seek help / next steps
Avoid borrowing money without understanding repayment.

Practice and reflection
Sketch a simple business plan.',category='Leadership and Life Skills' WHERE title='Entrepreneurship';
INSERT INTO resources(title,category,body) SELECT 'Communication skills','Leadership and Life Skills','What is it?
Communication means exchanging ideas clearly and respectfully.

Understanding the topic
Listening, tone and body language influence understanding.

Step-by-step practical guidance
Listen without interrupting, repeat the main idea, ask a clarifying question and explain your own view calmly.

When to seek help / next steps
Seek mediation when disagreements become unsafe.

Practice and reflection
Practise summarising a partner’s explanation.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Communication skills');
UPDATE resources SET body='What is it?
Communication means exchanging ideas clearly and respectfully.

Understanding the topic
Listening, tone and body language influence understanding.

Step-by-step practical guidance
Listen without interrupting, repeat the main idea, ask a clarifying question and explain your own view calmly.

When to seek help / next steps
Seek mediation when disagreements become unsafe.

Practice and reflection
Practise summarising a partner’s explanation.',category='Leadership and Life Skills' WHERE title='Communication skills';
UPDATE resources SET body='What is it?
HTML means HyperText Markup Language. It structures webpages; CSS controls appearance.

Understanding the topic
Elements use tags: <h1> for headings, <p> for paragraphs, <a> for links and <img> for images with alt text. The head contains metadata; the body contains visible content.

Step-by-step practical guidance
1. Open VS Code.
2. Create index.html.
3. Type the example below.
4. Save the file.
5. Open it in your browser.
6. Change the heading and refresh.

<!DOCTYPE html>
<html lang="en">
<head><title>My first page</title></head>
<body>
<h1>Welcome</h1>
<p>I am learning HTML.</p>
<a href="https://example.com">Example link</a>
</body>
</html>

To style it, add <style>body { font-family: Arial; color: purple; }</style> inside head.

When to seek help / next steps
If the page shows code instead of rendering, check that the filename ends in .html rather than .txt.

Practice and reflection
Create a page with a heading, two paragraphs and a link.' WHERE title='Introduction to HTML';
UPDATE resources SET body='What is it?
Effective study means actively remembering and applying information.

Understanding the topic
Retrieval practice and spaced review are more useful than repeatedly reading alone.

Step-by-step practical guidance
Choose a topic, close the book, write what you remember, check errors and review again tomorrow.

When to seek help / next steps
Ask a teacher about concepts you cannot explain.

Practice and reflection
Create five practice questions.' WHERE title='Study planning';
UPDATE resources SET body='What is it?
Communication means exchanging ideas clearly and respectfully.

Understanding the topic
Listening, tone and body language influence understanding.

Step-by-step practical guidance
Listen without interrupting, repeat the main idea, ask a clarifying question and explain your own view calmly.

When to seek help / next steps
Seek mediation when disagreements become unsafe.

Practice and reflection
Practise summarising a partner’s explanation.' WHERE title='Leadership and teamwork';
COMMIT;
SELECT COUNT(*) AS total_lessons FROM resources;