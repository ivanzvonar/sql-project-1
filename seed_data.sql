-- USERS
INSERT INTO users (first_name, last_name, email, department) VALUES
('Ivan', 'Horvat', 'ivan.horvat@company.com', 'Sales'),
('Ana', 'Kovač', 'ana.kovac@company.com', 'Finance'),
('Marko', 'Marić', 'marko.maric@company.com', 'Warehouse'),
('Petra', 'Babić', 'petra.babic@company.com', 'HR'),
('Luka', 'Novak', 'luka.novak@company.com', 'IT'),
('Maja', 'Jurić', 'maja.juric@company.com', 'Management'),
('Filip', 'Perić', 'filip.peric@company.com', 'Sales'),
('Nina', 'Grgić', 'nina.grgic@company.com', 'Finance'),
('Tomislav', 'Radić', 'tomislav.radic@company.com', 'Warehouse'),
('Sara', 'Božić', 'sara.bozic@company.com', 'HR');

-- AGENTS
INSERT INTO agents (first_name, last_name, email, support_level) VALUES
('Dario', 'Ivić', 'dario.ivic@company.com', 'Junior'),
('Karlo', 'Šimić', 'karlo.simic@company.com', 'Mid'),
('Marina', 'Zorić', 'marina.zoric@company.com', 'Senior');

-- CATEGORIES
INSERT INTO ticket_categories (category_name) VALUES
('Login issue'),
('Network problem'),
('Printer issue'),
('Software bug'),
('Database issue'),
('Email problem'),
('Hardware issue');

-- TICKETS
INSERT INTO tickets (user_id, agent_id, category_id, title, description, status, priority, created_at, resolved_at) VALUES
(1, 1, 1, 'Cannot login to CRM', 'User cannot login with correct credentials.', 'Resolved', 'High', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 day'),
(2, 2, 6, 'Outlook not syncing', 'Emails are not syncing in Outlook.', 'In Progress', 'Medium', NOW() - INTERVAL '1 day', NULL),
(3, 1, 2, 'Slow warehouse network', 'Warehouse reports very slow connection.', 'Open', 'High', NOW() - INTERVAL '3 hours', NULL),
(4, 3, 3, 'Printer not working', 'Printer shows offline status.', 'Resolved', 'Low', NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days'),
(5, 2, 4, 'App crashes on start', 'Application crashes immediately.', 'Escalated', 'Critical', NOW() - INTERVAL '5 hours', NULL),
(6, 3, 5, 'Incorrect database data', 'Customer data appears incorrect.', 'In Progress', 'High', NOW() - INTERVAL '6 hours', NULL),
(7, 1, 7, 'Laptop overheating', 'Device gets very hot after short usage.', 'Open', 'Medium', NOW() - INTERVAL '1 day', NULL),
(8, 2, 1, 'Password reset needed', 'User forgot password.', 'Resolved', 'Low', NOW() - INTERVAL '4 days', NOW() - INTERVAL '4 days'),
(9, 3, 6, 'Email sending fails', 'Emails are not being sent.', 'Open', 'High', NOW() - INTERVAL '2 hours', NULL),
(10, 1, 2, 'VPN connection fails', 'User cannot connect to VPN.', 'In Progress', 'High', NOW() - INTERVAL '7 hours', NULL),
(1, 2, 4, 'Error after update', 'System shows error after update.', 'Resolved', 'Medium', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 day'),
(2, 3, 3, 'Printer jam issue', 'Paper jam error persists.', 'Open', 'Low', NOW() - INTERVAL '5 hours', NULL),
(3, 1, 5, 'Missing records', 'Some database records missing.', 'Escalated', 'Critical', NOW() - INTERVAL '10 hours', NULL),
(4, 2, 6, 'Spam emails issue', 'Receiving too many spam emails.', 'Resolved', 'Low', NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days'),
(5, 3, 2, 'Internet disconnecting', 'Frequent internet disconnects.', 'Open', 'High', NOW() - INTERVAL '8 hours', NULL),
(6, 1, 1, 'Account locked', 'User account locked after attempts.', 'Resolved', 'Medium', NOW() - INTERVAL '2 days', NOW() - INTERVAL '2 days'),
(7, 2, 7, 'Broken keyboard', 'Keyboard not responding.', 'Open', 'Low', NOW() - INTERVAL '1 day', NULL),
(8, 3, 4, 'Software freeze', 'Application freezes randomly.', 'In Progress', 'Medium', NOW() - INTERVAL '6 hours', NULL),
(9, 1, 2, 'Network latency', 'High latency reported.', 'Open', 'High', NOW() - INTERVAL '3 hours', NULL),
(10, 2, 6, 'Email attachments fail', 'Attachments not sending.', 'Resolved', 'Medium', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 day');

-- LOGS
INSERT INTO ticket_logs (ticket_id, log_message, created_at) VALUES
(1, 'Ticket created by user', NOW() - INTERVAL '2 days'),
(1, 'Agent reviewed login issue', NOW() - INTERVAL '1 day'),
(1, 'Password reset performed', NOW() - INTERVAL '1 day'),

(2, 'Ticket created by user', NOW() - INTERVAL '1 day'),
(2, 'Agent checking email server', NOW() - INTERVAL '10 hours'),

(3, 'Ticket created by user', NOW() - INTERVAL '3 hours'),
(3, 'Network diagnostics started', NOW() - INTERVAL '2 hours'),

(5, 'Ticket escalated to dev team', NOW() - INTERVAL '4 hours'),
(6, 'Database checked for inconsistencies', NOW() - INTERVAL '5 hours'),

(9, 'User reported sending issue', NOW() - INTERVAL '2 hours'),
(10, 'VPN logs analyzed', NOW() - INTERVAL '6 hours'),

(13, 'Critical issue escalated', NOW() - INTERVAL '9 hours'),
(15, 'Network issue under investigation', NOW() - INTERVAL '7 hours');