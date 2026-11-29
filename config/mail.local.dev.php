<?php
// Local Laragon — uses Hostinger SMTP. GITIGNORED: never commit this file.
// Auto-loaded by config/mail.php on local hosts when SMTP_PASSWORD is not set in .env.
define('SMTP_HOST', 'smtp.hostinger.com');
define('SMTP_PORT', 465);
define('SMTP_SECURE', 'ssl');
define('SMTP_USERNAME', 'amaccdavaobeta@ama-ojtportal.com');
define('SMTP_PASSWORD', 'Sin@bawangbangus0607');
define('MAIL_FROM_EMAIL', 'amaccdavaobeta@ama-ojtportal.com');
define('MAIL_FROM_NAME', 'AMA Education System - College Department');

// Separate mailbox for student registration verification emails.
define('REGISTRATION_SMTP_USERNAME', 'registrationbeta@ama-ojtportal.com');
define('REGISTRATION_SMTP_PASSWORD', 'Sin@bawangbangus0607');
define('REGISTRATION_MAIL_FROM_EMAIL', 'registrationbeta@ama-ojtportal.com');
define('REGISTRATION_MAIL_FROM_NAME', 'AMA OJT Student Registration');
