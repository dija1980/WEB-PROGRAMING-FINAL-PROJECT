SET NAMES utf8mb4;
-- database.sql
CREATE TABLE IF NOT EXISTS users(id INT AUTO_INCREMENT PRIMARY KEY,full_name VARCHAR(100),email VARCHAR(190) UNIQUE,password_hash VARCHAR(255),role ENUM('Student','Volunteer','Mentor','Administrator'),interest VARCHAR(100),bio TEXT,photo MEDIUMBLOB,photo_type VARCHAR(30),active TINYINT DEFAULT 1);
CREATE TABLE IF NOT EXISTS events(id INT AUTO_INCREMENT PRIMARY KEY,title VARCHAR(150),category VARCHAR(100),body TEXT,event_date DATE,location VARCHAR(150));
CREATE TABLE IF NOT EXISTS resources(id INT AUTO_INCREMENT PRIMARY KEY,title VARCHAR(150),category VARCHAR(100),body TEXT);
CREATE TABLE IF NOT EXISTS registrations(user_id INT,event_id INT,status VARCHAR(20) DEFAULT 'Registered',PRIMARY KEY(user_id,event_id),FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(event_id) REFERENCES events(id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS progress(user_id INT,resource_id INT,PRIMARY KEY(user_id,resource_id),FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(resource_id) REFERENCES resources(id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS posts(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT,body TEXT,parent_id INT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(parent_id) REFERENCES posts(id) ON DELETE CASCADE);
CREATE TABLE IF NOT EXISTS mentorship(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT,mentor_id INT,goal TEXT,status VARCHAR(20) DEFAULT 'Pending',UNIQUE(user_id,mentor_id),FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(mentor_id) REFERENCES users(id) ON DELETE CASCADE);
INSERT IGNORE INTO events VALUES(1,'Digital skills workshop','Technology','Learn basic web development and online safety.',DATE_ADD(CURDATE(),INTERVAL 7 DAY),'Demo learning centre'),(2,'Girls in leadership','Leadership','Practice teamwork and communication.',DATE_ADD(CURDATE(),INTERVAL 14 DAY),'Demo community hall'),(3,'Volunteer outreach','Education','Plan inclusive education outreach.',DATE_ADD(CURDATE(),INTERVAL 21 DAY),'Demo learning centre');
INSERT IGNORE INTO resources VALUES(1,'Introduction to HTML','Technology','HTML structures a web page. Use headings, paragraphs and links. Practice creating a personal introduction page with meaningful alternative text.'),(2,'Study planning','Education','Set a weekly goal, divide it into manageable tasks and review your progress.'),(3,'Leadership and teamwork','Leadership','Listen actively, share responsibilities fairly and agree on a common goal.'),(4,'Online safety','Technology','Use unique passwords and avoid sharing private details publicly. Report suspicious messages.');


-- upgrade.sql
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


-- content_upgrade.sql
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

-- role_upgrade.sql
SET NAMES utf8mb4;
START TRANSACTION;
INSERT INTO resources(title,category,body) SELECT 'Planning a community outreach','Volunteer Development','What is it?
Outreach means bringing useful information and support to people who may not otherwise receive it.

Understanding the topic
Choose a specific audience and ask a school or community leader what barriers girls face. Avoid assuming that everyone needs the same support. Set one measurable objective, such as explaining scholarship application steps to 15 learners.

Step-by-step practical guidance
1. Obtain permission from the organiser.
2. Prepare a short agenda and accessible materials.
3. Assign roles for welcoming, facilitation and attendance.
4. Deliver the session with a supervising adult.
5. Collect anonymous feedback and record aggregate attendance.

Practice and reflection
Draft a 45-minute outreach agenda with a clear objective, materials and a feedback question.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Planning a community outreach');
INSERT INTO resources(title,category,body) SELECT 'Safeguarding and responsible volunteering','Volunteer Development','What is it?
Safeguarding means preventing harm and responding appropriately when someone may be unsafe.

Understanding the topic
Keep interactions with minors within approved, supervised activities. Never request private photos, secret meetings or personal contact details. Do not promise secrecy if a child reports harm.

Step-by-step practical guidance
1. Learn the organisation’s reporting procedure before an event.
2. Listen calmly if someone raises a concern.
3. Avoid investigating or asking leading questions.
4. Report promptly to the designated safeguarding lead.
5. If immediate danger exists, seek emergency assistance.

Practice and reflection
A learner asks to meet privately outside a workshop. Explain how you would maintain boundaries and arrange supervised support.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Safeguarding and responsible volunteering');
INSERT INTO resources(title,category,body) SELECT 'Running an inclusive workshop','Volunteer Development','What is it?
An inclusive workshop gives people with different abilities and backgrounds a meaningful opportunity to participate.

Understanding the topic
Use plain language, readable print, verbal explanations and flexible participation. Ask about accessibility needs without demanding medical details. Avoid embarrassing learners who cannot read or speak confidently.

Step-by-step practical guidance
1. Check venue access and seating.
2. Prepare a short demonstration and a written handout.
3. Offer individual or group practice.
4. Invite questions without forcing anyone to speak.
5. Ask participants what could be improved.

Practice and reflection
Adapt a digital literacy session for a learner with limited reading skills and a learner with low vision.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Running an inclusive workshop');
INSERT INTO resources(title,category,body) SELECT 'Building a structured mentorship plan','Mentor Development','What is it?
Mentorship is a supportive learning relationship with agreed goals and professional boundaries.

Understanding the topic
A mentor helps learners make their own decisions rather than controlling them. Start with a realistic goal and review progress. For minors, use approved supervised arrangements and avoid private off-platform contact.

Step-by-step practical guidance
1. Review the request and confirm it fits your expertise.
2. Agree on a specific learning goal.
3. Break it into small weekly tasks.
4. Review progress and provide constructive feedback.
5. Refer issues outside your expertise to appropriate professionals.

Practice and reflection
Create a four-week study support plan with one measurable outcome each week.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Building a structured mentorship plan');
INSERT INTO resources(title,category,body) SELECT 'Giving constructive feedback','Mentor Development','What is it?
Constructive feedback explains what is working and how a learner can improve.

Understanding the topic
Focus on the task rather than the person. Be specific: instead of saying a learner is bad at coding, explain which HTML element is missing and why it matters. Ask learners to reflect before offering a solution.

Step-by-step practical guidance
1. Ask what the learner intended to achieve.
2. Identify one strength.
3. Describe one improvement with an example.
4. Let the learner try again.
5. Agree on a follow-up goal.

Practice and reflection
Write feedback for a learner who created a webpage without headings or alternative text.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Giving constructive feedback');
INSERT INTO resources(title,category,body) SELECT 'Boundaries and referral for mentors','Mentor Development','What is it?
Professional boundaries keep mentorship safe, respectful and focused on learning.

Understanding the topic
Mentors are not automatically doctors, counsellors or safeguarding professionals. Do not diagnose, prescribe or ask for intimate details. Avoid gifts, secret conversations and private meetings with minors.

Step-by-step practical guidance
1. Explain the limits of your role.
2. Listen without judgment.
3. If a learner asks a medical question, provide general educational signposting.
4. Follow safeguarding procedures if harm is disclosed.
5. Use approved communication and record only necessary information.

Practice and reflection
A learner reports severe pain and asks which medicine to take. Practice a response that encourages appropriate medical care without prescribing.

Key takeaway
Apply these steps within approved organisation policies and ask a supervisor when uncertain.' WHERE NOT EXISTS (SELECT 1 FROM resources WHERE title='Boundaries and referral for mentors');
COMMIT;