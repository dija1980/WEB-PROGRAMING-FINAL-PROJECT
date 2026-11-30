USE gcean_final;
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