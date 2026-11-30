USE gcean_final;
SET @ddl=IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='users' AND COLUMN_NAME='age'),'SELECT 1','ALTER TABLE users ADD COLUMN age SMALLINT UNSIGNED NULL');
PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @ddl=IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='posts' AND COLUMN_NAME='category'),'SELECT 1','ALTER TABLE posts ADD COLUMN category VARCHAR(100) NOT NULL DEFAULT ''General discussion''');
PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;
CREATE TABLE IF NOT EXISTS mentor_applications(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT UNIQUE,body TEXT,status VARCHAR(20) DEFAULT 'Pending',FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE);
INSERT INTO resources(title,category,body) SELECT 'Understanding puberty','Health and Body Education','Understanding the topic
Puberty is the process of physical and emotional development. Breasts may begin developing at different ages, and one may grow faster than the other. Hair, sweat and skin changes are common.

Practical guidance
Wash gently, wear comfortable clothing and ask a trusted adult about changes that worry you. Development is not a competition.

When to seek support / next steps
Seek medical advice if changes are painful, unusually early or absent when expected.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Understanding puberty');
INSERT INTO resources(title,category,body) SELECT 'Menstruation and menstrual hygiene','Health and Body Education','Understanding the topic
A period is the shedding of the uterine lining. Early cycles can be irregular. Menstrual blood is not dirty.

Practical guidance
Use clean pads or other suitable products, change them regularly, wash hands and track your cycle. Rest and gentle warmth may help cramps.

When to seek support / next steps
Seek care for very heavy bleeding, fainting or severe pain.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Menstruation and menstrual hygiene');
INSERT INTO resources(title,category,body) SELECT 'Vaginal discharge and reproductive anatomy','Health and Body Education','Understanding the topic
Clear or white vaginal discharge is often normal and helps keep the vagina healthy. Amount and texture vary. The vulva is the external genital area; the vagina is internal.

Practical guidance
Wash the external area gently with water, avoid douching and scented products, and wear breathable underwear. Normal discharge does not mean you are dirty.

When to seek support / next steps
Seek medical advice for itching, burning, strong unpleasant smell, green or grey discharge, pelvic pain or unexpected bleeding.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Vaginal discharge and reproductive anatomy');
INSERT INTO resources(title,category,body) SELECT 'Sexual and reproductive health','Health and Body Education','Understanding the topic
Sex education includes understanding reproduction, consent, pregnancy prevention and sexually transmitted infections. Pregnancy can occur when sperm fertilises an egg. Some infections have no symptoms.

Practical guidance
No one owes anyone sexual activity. Condoms reduce STI and pregnancy risk; a healthcare professional can explain contraception and testing. Ask a trusted adult or clinician for confidential age-appropriate guidance.

When to seek support / next steps
Seek prompt care after unwanted sexual contact or possible infection or pregnancy. You deserve support.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Sexual and reproductive health');
INSERT INTO resources(title,category,body) SELECT 'Personal hygiene','Health and Body Education','Understanding the topic
Sweating and oily skin often increase during puberty. Hygiene supports comfort, not shame.

Practical guidance
Wash regularly, change underwear, brush teeth twice daily and use gentle skin products. Avoid harsh bleaching or intimate cleansers.

When to seek support / next steps
Persistent painful skin problems or unusual symptoms deserve medical advice.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Personal hygiene');
INSERT INTO resources(title,category,body) SELECT 'Building self-confidence','Mental and Emotional Wellbeing','Understanding the topic
Confidence grows through practice rather than perfection.

Practical guidance
Choose one achievable goal, notice progress and speak to yourself respectfully.

When to seek support / next steps
Ask for support if fear prevents everyday activities.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Building self-confidence');
INSERT INTO resources(title,category,body) SELECT 'Managing stress','Mental and Emotional Wellbeing','Understanding the topic
Stress is a response to demands and uncertainty.

Practical guidance
Break tasks into smaller steps, sleep regularly, take breaks and speak with someone trustworthy.

When to seek support / next steps
Seek professional support if distress persists or affects daily life.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Managing stress');
INSERT INTO resources(title,category,body) SELECT 'Body positivity','Mental and Emotional Wellbeing','Understanding the topic
Bodies develop at different rates and appearance does not determine worth.

Practical guidance
Limit harmful comparisons and focus on what your body allows you to do.

When to seek support / next steps
Talk to a trusted adult if appearance worries affect eating or wellbeing.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Body positivity');
INSERT INTO resources(title,category,body) SELECT 'Emotional intelligence','Mental and Emotional Wellbeing','Understanding the topic
Recognising emotions helps us choose how to respond.

Practical guidance
Name the feeling, identify its cause and express it without harming yourself or others.

When to seek support / next steps
Ask for help when emotions feel unmanageable.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Emotional intelligence');
INSERT INTO resources(title,category,body) SELECT 'Healthy friendships','Mental and Emotional Wellbeing','Understanding the topic
Healthy friendships involve respect, trust and mutual choice.

Practical guidance
Set boundaries, listen and avoid pressure to share secrets or do unsafe things.

When to seek support / next steps
Tell a trusted adult about threats or bullying.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Healthy friendships');
INSERT INTO resources(title,category,body) SELECT 'Right to education','Girls’ Rights and Personal Safety','Understanding the topic
Every child deserves access to education without discrimination.

Practical guidance
Identify barriers and discuss practical support with teachers or trusted adults.

When to seek support / next steps
Seek local child protection support if education is being denied through abuse.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Right to education');
INSERT INTO resources(title,category,body) SELECT 'Gender equality','Girls’ Rights and Personal Safety','Understanding the topic
Gender should not determine educational opportunity or leadership potential.

Practical guidance
Challenge stereotypes respectfully and support equal participation.

When to seek support / next steps
Report harassment through appropriate trusted channels.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Gender equality');
INSERT INTO resources(title,category,body) SELECT 'Consent and boundaries','Girls’ Rights and Personal Safety','Understanding the topic
Consent is freely given, informed and reversible. Silence or pressure is not consent. Children deserve protection from exploitation.

Practical guidance
Respect a refusal immediately. You may say no to unwanted touch and seek help.

When to seek support / next steps
If someone pressures or harms you, tell a trusted adult or safeguarding professional.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Consent and boundaries');
INSERT INTO resources(title,category,body) SELECT 'Recognising abuse and seeking help','Girls’ Rights and Personal Safety','Understanding the topic
Abuse can be physical, emotional or sexual and is never justified by the person experiencing it.

Practical guidance
Move to a safe place if possible and tell a trusted adult, healthcare worker or child protection service.

When to seek support / next steps
If in immediate danger seek local emergency help. After sexual assault seek prompt medical care.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Recognising abuse and seeking help');
INSERT INTO resources(title,category,body) SELECT 'Online safety','Girls’ Rights and Personal Safety','Understanding the topic
Online contacts may not be who they claim to be.

Practical guidance
Use strong passwords, avoid sharing addresses or intimate images, block and report threatening accounts.

When to seek support / next steps
Tell a trusted adult if someone threatens or exploits you.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Online safety');
INSERT INTO resources(title,category,body) SELECT 'Effective study techniques','Academic and Career Development','Understanding the topic
Active recall and spaced practice help learning.

Practical guidance
Read a section, close the book, explain it from memory and review later.

When to seek support / next steps
Ask a teacher to clarify difficult concepts.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Effective study techniques');
INSERT INTO resources(title,category,body) SELECT 'Career planning','Academic and Career Development','Understanding the topic
Career planning connects interests with skills and opportunities.

Practical guidance
List strengths, research two careers and identify training requirements.

When to seek support / next steps
Consult a teacher or career adviser before major decisions.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Career planning');
INSERT INTO resources(title,category,body) SELECT 'Scholarship awareness','Academic and Career Development','Understanding the topic
Scholarships may support tuition or other educational costs.

Practical guidance
Check official eligibility, deadlines and documents. Never pay suspicious application fees.

When to seek support / next steps
Ask a trusted adviser to verify offers.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Scholarship awareness');
INSERT INTO resources(title,category,body) SELECT 'Time management','Academic and Career Development','Understanding the topic
Planning helps balance school, rest and responsibilities.

Practical guidance
Prioritise tasks, use a calendar and leave time for unexpected work.

When to seek support / next steps
Adjust your schedule when it becomes unrealistic.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Time management');
INSERT INTO resources(title,category,body) SELECT 'Examination preparation','Academic and Career Development','Understanding the topic
Effective revision combines practice and rest.

Practical guidance
Use past questions, review mistakes and prepare materials early.

When to seek support / next steps
Ask for support if examination anxiety becomes overwhelming.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Examination preparation');
INSERT INTO resources(title,category,body) SELECT 'Introduction to computers','Technology and Digital Literacy','Understanding the topic
Hardware is physical equipment; software provides instructions.

Practical guidance
Identify input, processing, storage and output devices. Practice saving a document.

When to seek support / next steps
Back up important files.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Introduction to computers');
INSERT INTO resources(title,category,body) SELECT 'HTML and CSS','Technology and Digital Literacy','Understanding the topic
HTML structures content and CSS controls presentation.

Practical guidance
Create a page with a heading, paragraph and link, then style it with CSS.

When to seek support / next steps
Use meaningful headings and alternative text.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='HTML and CSS');
INSERT INTO resources(title,category,body) SELECT 'Internet literacy','Technology and Digital Literacy','Understanding the topic
Online information varies in reliability.

Practical guidance
Check the author, date and evidence; compare credible sources.

When to seek support / next steps
Avoid sharing personal information on unknown sites.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Internet literacy');
INSERT INTO resources(title,category,body) SELECT 'Introduction to programming','Technology and Digital Literacy','Understanding the topic
An algorithm is a sequence of steps to solve a problem.

Practical guidance
Write pseudocode for calculating a total, then test different inputs.

When to seek support / next steps
Debug one issue at a time.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Introduction to programming');
INSERT INTO resources(title,category,body) SELECT 'Digital communication','Technology and Digital Literacy','Understanding the topic
Clear digital communication uses respectful language and relevant details.

Practical guidance
Write a subject, greeting, concise message and closing.

When to seek support / next steps
Check recipients before sending sensitive information.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Digital communication');
INSERT INTO resources(title,category,body) SELECT 'Public speaking','Leadership and Life Skills','Understanding the topic
Good presentations have a clear purpose and structure.

Practical guidance
Prepare an introduction, three main points and a conclusion; practise aloud.

When to seek support / next steps
Use feedback to improve.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Public speaking');
INSERT INTO resources(title,category,body) SELECT 'Financial literacy','Leadership and Life Skills','Understanding the topic
A budget compares income with expenses.

Practical guidance
List needs and wants, set a savings goal and track spending.

When to seek support / next steps
Avoid offers promising guaranteed quick money.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Financial literacy');
INSERT INTO resources(title,category,body) SELECT 'Decision-making','Leadership and Life Skills','Understanding the topic
Good decisions consider options and consequences.

Practical guidance
Identify the problem, compare alternatives and choose a safe practical option.

When to seek support / next steps
Ask a trusted person about high-risk choices.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Decision-making');
INSERT INTO resources(title,category,body) SELECT 'Entrepreneurship','Leadership and Life Skills','Understanding the topic
Entrepreneurship identifies a need and develops a solution.

Practical guidance
Interview potential customers, estimate costs and test a small idea.

When to seek support / next steps
Avoid borrowing money without understanding repayment.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Entrepreneurship');
INSERT INTO resources(title,category,body) SELECT 'Communication skills','Leadership and Life Skills','Understanding the topic
Communication involves listening as well as speaking.

Practical guidance
Use clear language, ask questions and summarise what you heard.

When to seek support / next steps
Respect different viewpoints and boundaries.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Communication skills');
UPDATE events SET body=CONCAT(body,'\n\nActivities: guided introduction, group practice and reflection. Bring a notebook. Open to registered members. Facilitator: demonstration programme team.') WHERE id IN (1,2,3) AND body NOT LIKE '%Activities:%';

UPDATE resources SET body='HTML stands for HyperText Markup Language. It describes the structure and meaning of content in a browser. CSS controls appearance and JavaScript can add behaviour. A website can start with a simple HTML file.

Building a page
Create a file named index.html. Begin with <!doctype html>, then use <html lang="en">, <head> and <body>. The head contains the page title; the body contains visible content. Use <h1> for the main heading, <p> for paragraphs, <a href="about.html">About</a> for links and <img src="photo.jpg" alt="Students reading"> for images. Most elements have opening and closing tags.

Accessibility and good practice
Use meaningful headings in order, descriptive link text and alternative text for informative images. Do not use headings merely to enlarge text. Save the file and open it in a browser. If a link fails, check the filename and folder.

Practice exercise
Build a page about your favourite subject with a heading, two paragraphs, a list of three goals and a link to another page. Explain the difference between HTML and CSS. Further reading: https://developer.mozilla.org/en-US/docs/Learn_web_development' WHERE title='Introduction to HTML';

UPDATE resources SET body='A study plan turns a large goal into smaller tasks. Begin by listing subjects, deadlines and difficult topics. Allocate realistic sessions with breaks rather than studying all night.

Example: if a test is on Friday, review notes on Monday, practise questions on Tuesday, explain difficult concepts on Wednesday and complete a timed practice on Thursday. Use active recall: close your notes and write what you remember, then check mistakes. Revisit topics over several days.

Practice: create a weekly timetable with school, rest and study time. At the end of each session record what you understood and what needs another review. Ask a teacher for help when a topic remains unclear.' WHERE title='Study planning';

UPDATE resources SET body='Leadership means helping a group achieve a shared goal, not simply giving orders. A good leader listens, delegates fairly and accepts responsibility. Teamwork requires clear roles and respectful communication.

Example: for a school outreach project, agree on the objective, assign research, materials and presentation tasks, and set a deadline. Hold short check-ins. If disagreement arises, listen to each person''s concern and choose a solution based on the goal rather than popularity.

Practice: plan a small group activity, assign roles and evaluate whether everyone had a chance to contribute. Reflect on one improvement for the next meeting.' WHERE title='Leadership and teamwork';

UPDATE resources SET body='Protect your accounts with long unique passwords and two-factor authentication where available. Never share passwords or verification codes. A message demanding urgent payment or login details may be phishing; check the sender independently before clicking.

Protect your privacy: avoid publishing your address, school timetable, phone number or intimate images. If someone pressures you to share private information, stop responding, block and report them, and tell a trusted adult. Do not meet an online stranger alone.

Practice: examine a fictional message promising a scholarship in exchange for a password. Identify warning signs and explain how to verify the opportunity through an official source.' WHERE title='Online safety';

UPDATE resources SET body='Understanding the topic
Puberty is the process of physical and emotional development. Breasts may begin developing at different ages, and one may grow faster than the other. Hair, sweat and skin changes are common.

Practical guidance
Wash gently, wear comfortable clothing and ask a trusted adult about changes that worry you. Development is not a competition.

When to seek support / next steps
Seek medical advice if changes are painful, unusually early or absent when expected.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Breast development, pubic hair and growth spurts do not happen in the same order for everyone. A training bra is optional and should be comfortable. A first period may arrive before a girl expects it; keeping a pad and spare underwear in a bag can help. Ask a healthcare professional if puberty signs start before age eight or breast development has not started by thirteen.' WHERE title='Understanding puberty';

UPDATE resources SET body='Understanding the topic
A period is the shedding of the uterine lining. Early cycles can be irregular. Menstrual blood is not dirty.

Practical guidance
Use clean pads or other suitable products, change them regularly, wash hands and track your cycle. Rest and gentle warmth may help cramps.

When to seek support / next steps
Seek care for very heavy bleeding, fainting or severe pain.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
The menstrual cycle is counted from the first day of one period to the first day of the next. Record dates and symptoms privately. Change pads when wet or soiled, wrap used pads and dispose of them safely. If bleeding soaks a pad every hour for several hours, or causes dizziness, seek prompt medical care.' WHERE title='Menstruation and menstrual hygiene';

UPDATE resources SET body='Understanding the topic
Clear or white vaginal discharge is often normal and helps keep the vagina healthy. Amount and texture vary. The vulva is the external genital area; the vagina is internal.

Practical guidance
Wash the external area gently with water, avoid douching and scented products, and wear breathable underwear. Normal discharge does not mean you are dirty.

When to seek support / next steps
Seek medical advice for itching, burning, strong unpleasant smell, green or grey discharge, pelvic pain or unexpected bleeding.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
The cervix connects the uterus and vagina; ovaries release eggs and produce hormones. Normal discharge can become slippery around ovulation or thicker at other times. Avoid inserting cleansing products. New strong odour, itching, pain or green discharge warrants medical advice; fever with pelvic pain needs prompt care.' WHERE title='Vaginal discharge and reproductive anatomy';

UPDATE resources SET body='Understanding the topic
Sex education includes understanding reproduction, consent, pregnancy prevention and sexually transmitted infections. Pregnancy can occur when sperm fertilises an egg. Some infections have no symptoms.

Practical guidance
No one owes anyone sexual activity. Condoms reduce STI and pregnancy risk; a healthcare professional can explain contraception and testing. Ask a trusted adult or clinician for confidential age-appropriate guidance.

When to seek support / next steps
Seek prompt care after unwanted sexual contact or possible infection or pregnancy. You deserve support.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Pregnancy can occur when sperm fertilises an egg. Condoms reduce the risk of pregnancy and many sexually transmitted infections; other contraceptives may prevent pregnancy but do not protect against infections. Consent must be freely given and can be withdrawn. A health professional can explain confidential testing and contraception; no one should pressure a young person into sexual activity.' WHERE title='Sexual and reproductive health';

UPDATE resources SET body='Understanding the topic
Sweating and oily skin often increase during puberty. Hygiene supports comfort, not shame.

Practical guidance
Wash regularly, change underwear, brush teeth twice daily and use gentle skin products. Avoid harsh bleaching or intimate cleansers.

When to seek support / next steps
Persistent painful skin problems or unusual symptoms deserve medical advice.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Wash hands before eating and after using the toilet. Brush teeth twice daily with fluoride toothpaste. Change sweaty clothes and underwear regularly. Wash the vulva externally with water; the vagina cleans itself. Persistent irritation or sores need medical advice.' WHERE title='Personal hygiene';

UPDATE resources SET body='Understanding the topic
Confidence grows through practice rather than perfection.

Practical guidance
Choose one achievable goal, notice progress and speak to yourself respectfully.

When to seek support / next steps
Ask for support if fear prevents everyday activities.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Confidence develops through practice, not perfection. Replace “I cannot do this” with a specific next step such as asking a teacher to explain one question. Keep a record of achievements, including small ones. Avoid comparing your progress with edited social media images.' WHERE title='Building self-confidence';

UPDATE resources SET body='Understanding the topic
Stress is a response to demands and uncertainty.

Practical guidance
Break tasks into smaller steps, sleep regularly, take breaks and speak with someone trustworthy.

When to seek support / next steps
Seek professional support if distress persists or affects daily life.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Notice signs such as tense muscles, poor sleep or difficulty concentrating. Break tasks into smaller steps, take short breaks and speak to someone trustworthy. If distress persists or affects daily life, seek professional support. If you might hurt yourself, seek immediate help from a trusted adult or emergency service.' WHERE title='Managing stress';

UPDATE resources SET body='Understanding the topic
Bodies develop at different rates and appearance does not determine worth.

Practical guidance
Limit harmful comparisons and focus on what your body allows you to do.

When to seek support / next steps
Talk to a trusted adult if appearance worries affect eating or wellbeing.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Bodies vary in shape, size, complexion and development. Social media images may be edited. Focus on what your body enables you to do and avoid harmful dieting or skin-lightening products. Seek support if worries about appearance interfere with eating or daily life.' WHERE title='Body positivity';

UPDATE resources SET body='Understanding the topic
Recognising emotions helps us choose how to respond.

Practical guidance
Name the feeling, identify its cause and express it without harming yourself or others.

When to seek support / next steps
Ask for help when emotions feel unmanageable.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Name the emotion, identify what triggered it and choose a response. For example, when upset by a friend, wait until calm and explain how the situation affected you rather than insulting them. Listening to others does not mean accepting mistreatment.' WHERE title='Emotional intelligence';

UPDATE resources SET body='Understanding the topic
Healthy friendships involve respect, trust and mutual choice.

Practical guidance
Set boundaries, listen and avoid pressure to share secrets or do unsafe things.

When to seek support / next steps
Tell a trusted adult about threats or bullying.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Healthy friends respect boundaries, celebrate achievements and allow disagreement. Pressure to share secrets, money or intimate images is a warning sign. Practise saying no clearly and seek support if a friendship becomes threatening.' WHERE title='Healthy friendships';

UPDATE resources SET body='Understanding the topic
Every child deserves access to education without discrimination.

Practical guidance
Identify barriers and discuss practical support with teachers or trusted adults.

When to seek support / next steps
Seek local child protection support if education is being denied through abuse.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Education helps people develop skills, participate in society and make informed choices. If school attendance is threatened by discrimination or financial barriers, speak to a teacher, guardian or relevant support organisation about available options.' WHERE title='Right to education';

UPDATE resources SET body='Understanding the topic
Gender should not determine educational opportunity or leadership potential.

Practical guidance
Challenge stereotypes respectfully and support equal participation.

When to seek support / next steps
Report harassment through appropriate trusted channels.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Equality means equal dignity and opportunity; equity means addressing barriers that prevent fair participation. For example, providing accessible learning materials or menstrual facilities can help students participate. Challenge stereotypes respectfully and support classmates.' WHERE title='Gender equality';

UPDATE resources SET body='Understanding the topic
Consent is freely given, informed and reversible. Silence or pressure is not consent. Children deserve protection from exploitation.

Practical guidance
Respect a refusal immediately. You may say no to unwanted touch and seek help.

When to seek support / next steps
If someone pressures or harms you, tell a trusted adult or safeguarding professional.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Consent is voluntary, informed and specific; silence or fear is not agreement. Anyone may change their mind. Practise boundaries in everyday situations such as borrowing belongings or taking photographs. If someone ignores a boundary, seek help from a trusted adult.' WHERE title='Consent and boundaries';

UPDATE resources SET body='Understanding the topic
Abuse can be physical, emotional or sexual and is never justified by the person experiencing it.

Practical guidance
Move to a safe place if possible and tell a trusted adult, healthcare worker or child protection service.

When to seek support / next steps
If in immediate danger seek local emergency help. After sexual assault seek prompt medical care.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Further reading: https://www.who.int/health-topics/adolescent-health and https://www.unicef.org/parenting (general educational references; not individual medical advice).

Deeper explanation and practical examples
Abuse can be physical, emotional, sexual or online. It is never the responsibility of a child to prevent an adult from abusing them. If unsafe, move to a safer place if possible and tell a trusted adult or professional. Do not confront a dangerous person alone.' WHERE title='Recognising abuse and seeking help';

UPDATE resources SET body='Understanding the topic
Active recall and spaced practice help learning.

Practical guidance
Read a section, close the book, explain it from memory and review later.

When to seek support / next steps
Ask a teacher to clarify difficult concepts.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Use active recall and spaced repetition. After reading, close the book and explain the idea in your own words. Practise questions and review errors the next day. A short focused session is often more useful than repeatedly rereading notes.' WHERE title='Effective study techniques';

UPDATE resources SET body='Understanding the topic
Career planning connects interests with skills and opportunities.

Practical guidance
List strengths, research two careers and identify training requirements.

When to seek support / next steps
Consult a teacher or career adviser before major decisions.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Identify interests, strengths and subjects you enjoy. Research entry requirements and typical duties for three careers. Ask a teacher or mentor about training routes. Set one achievable goal for this term and review it regularly.' WHERE title='Career planning';

UPDATE resources SET body='Understanding the topic
Scholarships may support tuition or other educational costs.

Practical guidance
Check official eligibility, deadlines and documents. Never pay suspicious application fees.

When to seek support / next steps
Ask a trusted adviser to verify offers.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Check official scholarship announcements, eligibility, deadlines and required documents. Keep a checklist and draft a personal statement describing achievements and goals. Be cautious of requests for upfront fees or passwords.' WHERE title='Scholarship awareness';

UPDATE resources SET body='Understanding the topic
Planning helps balance school, rest and responsibilities.

Practical guidance
Prioritise tasks, use a calendar and leave time for unexpected work.

When to seek support / next steps
Adjust your schedule when it becomes unrealistic.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
List tasks by urgency and importance. Schedule demanding work when you can concentrate, leave time for rest and avoid multitasking. Review your schedule weekly and adjust unrealistic goals.' WHERE title='Time management';

UPDATE resources SET body='Understanding the topic
Effective revision combines practice and rest.

Practical guidance
Use past questions, review mistakes and prepare materials early.

When to seek support / next steps
Ask for support if examination anxiety becomes overwhelming.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Create a revision calendar, practise past questions under timed conditions and review mistakes. Prepare materials the night before, sleep adequately and read instructions carefully during the examination.' WHERE title='Examination preparation';

UPDATE resources SET body='Understanding the topic
Hardware is physical equipment; software provides instructions.

Practical guidance
Identify input, processing, storage and output devices. Practice saving a document.

When to seek support / next steps
Back up important files.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Hardware includes the keyboard, screen and processor; software includes operating systems and applications. Files are stored in folders. Practise creating, renaming and backing up a document. Avoid installing unknown software.' WHERE title='Introduction to computers';

UPDATE resources SET body='Understanding the topic
HTML structures content and CSS controls presentation.

Practical guidance
Create a page with a heading, paragraph and link, then style it with CSS.

When to seek support / next steps
Use meaningful headings and alternative text.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
HTML provides structure and CSS controls presentation. Create an index.html file with a heading and paragraph, then link a stylesheet using <link rel="stylesheet" href="style.css">. In CSS, p { color: purple; } changes paragraph text colour. Test the page in a browser and use readable contrast.' WHERE title='HTML and CSS';

UPDATE resources SET body='Understanding the topic
Online information varies in reliability.

Practical guidance
Check the author, date and evidence; compare credible sources.

When to seek support / next steps
Avoid sharing personal information on unknown sites.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
A browser displays websites while a search engine helps locate information. Compare sources, check authors and dates, and distinguish advertisements from educational material. Never assume a search result is accurate simply because it appears first.' WHERE title='Internet literacy';

UPDATE resources SET body='Understanding the topic
An algorithm is a sequence of steps to solve a problem.

Practical guidance
Write pseudocode for calculating a total, then test different inputs.

When to seek support / next steps
Debug one issue at a time.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
An algorithm is a sequence of steps. Variables store values, conditions choose actions and loops repeat tasks. Write pseudocode to calculate the average of three marks, then test it with known values. Debug by checking each step.' WHERE title='Introduction to programming';

UPDATE resources SET body='Understanding the topic
Clear digital communication uses respectful language and relevant details.

Practical guidance
Write a subject, greeting, concise message and closing.

When to seek support / next steps
Check recipients before sending sensitive information.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Use a clear subject line, greeting and concise message when emailing a teacher. Check attachments and recipients before sending. Respect privacy and avoid forwarding rumours. Practise writing a polite request for academic support.' WHERE title='Digital communication';

UPDATE resources SET body='Understanding the topic
Good presentations have a clear purpose and structure.

Practical guidance
Prepare an introduction, three main points and a conclusion; practise aloud.

When to seek support / next steps
Use feedback to improve.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Plan an opening, three main points and a conclusion. Practise aloud, speak slowly and use examples. If nervous, pause and breathe normally. Ask a friend for feedback on clarity rather than perfection.' WHERE title='Public speaking';

UPDATE resources SET body='Understanding the topic
A budget compares income with expenses.

Practical guidance
List needs and wants, set a savings goal and track spending.

When to seek support / next steps
Avoid offers promising guaranteed quick money.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
A budget records income, expenses and savings. Distinguish needs from wants. For example, from 100 leones, allocate necessary transport and food before optional spending. Avoid borrowing without understanding repayment terms.' WHERE title='Financial literacy';

UPDATE resources SET body='Understanding the topic
Good decisions consider options and consequences.

Practical guidance
Identify the problem, compare alternatives and choose a safe practical option.

When to seek support / next steps
Ask a trusted person about high-risk choices.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Define the problem, list options, consider consequences and choose a safe realistic action. For example, compare two study schedules based on available time and deadlines. Review the result and adjust if needed.' WHERE title='Decision-making';

UPDATE resources SET body='Understanding the topic
Entrepreneurship identifies a need and develops a solution.

Practical guidance
Interview potential customers, estimate costs and test a small idea.

When to seek support / next steps
Avoid borrowing money without understanding repayment.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Identify a customer need, propose a product or service, estimate costs and test demand before spending heavily. Revenue minus expenses gives profit. Practise planning a small school stationery service with a simple budget.' WHERE title='Entrepreneurship';

UPDATE resources SET body='Understanding the topic
Communication involves listening as well as speaking.

Practical guidance
Use clear language, ask questions and summarise what you heard.

When to seek support / next steps
Respect different viewpoints and boundaries.

Reflection
Write down one thing you learned and one action you can take. Discuss questions with a trusted adult or educator.

Deeper explanation and practical examples
Use clear language, listen without interrupting and check understanding. When resolving disagreement, describe the problem rather than attacking the person. Practise explaining a difficult topic in simple words.' WHERE title='Communication skills';
