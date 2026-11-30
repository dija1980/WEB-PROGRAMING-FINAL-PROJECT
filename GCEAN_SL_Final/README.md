# GCEAN-SL Final Project
1. Extract GCEAN_SL_Final into C:\xampp\htdocs (do not overwrite Assignment 1).
2. Start Apache and MySQL in XAMPP.
3. Open http://localhost/phpmyadmin and import database.sql.
4. Open http://localhost/GCEAN_SL_Final/ and create a Student account.
5. For administrator access, register a separate account, then in phpMyAdmin select gcean_final > SQL and run UPDATE users SET role='Administrator' WHERE email='YOUR_ADMIN_EMAIL'; replace the email with the account you registered. Log in with that account. Create another account and use Admin > Manage members to assign Mentor.
6. Test student registration, profile photo, event registration, learning completion, forum replies, mentor requests and admin attendance/report. Sample events and lessons are fictional. Do not use real minors' personal data.
Database settings are in config.php. For hosting, configure host/database/user/password, import schema into the hosting database (remove CREATE DATABASE and USE if necessary), enable HTTPS and use a dedicated database user. Never publish real credentials to GitHub.
Original Assignment 1 emblem and PDO/session helpers retained. New database is separate. Homepage uses cropped generated imagery from approved mockup. No external image dependencies. Contact details and fake statistics removed. Accessibility includes labels, focus indicators, skip link, responsive layout and temporary text/contrast toggles. Not audited for WCAG compliance.
Validation: PHP syntax and public pages can be checked locally; full MySQL integration requires XAMPP. No live deployment included. Optional notifications and separate programme photography are not implemented. Volunteer opportunities are represented by events. 

## Upgrade existing installation (recommended)
Back up the existing folder and export gcean_final in phpMyAdmin. Extract this ZIP into htdocs and merge/replace matching files in GCEAN_SL_Final. Import upgrade.sql (not database.sql) in phpMyAdmin. It adds columns and lessons without deleting accounts or progress. XAMPP MariaDB supports ADD COLUMN IF NOT EXISTS. Existing members enter age in Account Settings. For a fresh installation import database.sql then upgrade.sql. For mentor workflow create an adult account, submit application under Mentorship, then sign in as administrator and approve under Mentor applications. Her Safe Space uses keyword matching, not AI, and does not save questions. Lessons are introductory educational material, not clinically reviewed. Public deployment with minors requires additional safeguarding and review.
