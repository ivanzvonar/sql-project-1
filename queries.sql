-- 1. Show all tickets
-- Basic overview of all support tickets.
SELECT *
FROM tickets;


-- 2. Show all open tickets
-- Helps support agents see which issues still need attention.
SELECT *
FROM tickets
WHERE status = 'Open'
ORDER BY created_at DESC;


-- 3. Show ticket details with user and category
-- Combines tickets with user and category data using JOIN.
SELECT 
    t.ticket_id,
    u.first_name || ' ' || u.last_name AS reported_by,
    u.department,
    c.category_name,
    t.title,
    t.status,
    t.priority,
    t.created_at
FROM tickets t
JOIN users u ON t.user_id = u.user_id
JOIN ticket_categories c ON t.category_id = c.category_id
ORDER BY t.created_at DESC;


-- 4. Show tickets assigned to each support agent
-- Shows which agent is responsible for each ticket.
SELECT
    t.ticket_id,
    a.first_name || ' ' || a.last_name AS agent_name,
    t.title,
    t.status,
    t.priority
FROM tickets t
JOIN agents a ON t.agent_id = a.agent_id
ORDER BY agent_name;


-- 5. Count tickets by status
-- Useful for understanding current workload.
SELECT 
    status,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY status
ORDER BY total_tickets DESC;


-- 6. Count tickets by priority
-- Helps identify how many high or critical issues exist.
SELECT 
    priority,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY priority
ORDER BY total_tickets DESC;


-- 7. Most common ticket categories
-- Shows which types of issues happen most often.
SELECT 
    c.category_name,
    COUNT(t.ticket_id) AS total_tickets
FROM tickets t
JOIN ticket_categories c ON t.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_tickets DESC;


-- 8. Users with the most reported tickets
-- Helps identify users or departments that report many issues.
SELECT
    u.first_name || ' ' || u.last_name AS user_name,
    u.department,
    COUNT(t.ticket_id) AS reported_tickets
FROM users u
JOIN tickets t ON u.user_id = t.user_id
GROUP BY user_name, u.department
ORDER BY reported_tickets DESC;


-- 9. Ticket logs for a specific ticket
-- Shows ticket history and actions taken by support.
SELECT
    t.ticket_id,
    t.title,
    l.log_message,
    l.created_at
FROM ticket_logs l
JOIN tickets t ON l.ticket_id = t.ticket_id
WHERE t.ticket_id = 1
ORDER BY l.created_at;


-- 10. Average resolution time in hours
-- Calculates how long it takes to resolve tickets on average.
SELECT
    ROUND(AVG(EXTRACT(EPOCH FROM (resolved_at - created_at)) / 3600), 2) AS avg_resolution_hours
FROM tickets
WHERE resolved_at IS NOT NULL;


-- 11. Tickets not resolved after 24 hours
-- Finds tickets that may need escalation.
SELECT
    ticket_id,
    title,
    status,
    priority,
    created_at,
    NOW() - created_at AS ticket_age
FROM tickets
WHERE resolved_at IS NULL
  AND created_at < NOW() - INTERVAL '24 hours'
ORDER BY created_at;


-- 12. Number of resolved tickets per agent
-- Shows agent productivity based on resolved/closed tickets.
SELECT
    a.first_name || ' ' || a.last_name AS agent_name,
    COUNT(t.ticket_id) AS resolved_tickets
FROM agents a
JOIN tickets t ON a.agent_id = t.agent_id
WHERE t.status = 'Resolved'
GROUP BY agent_name
ORDER BY resolved_tickets DESC;


-- 13. Latest activity per ticket
-- Shows the most recent log entry for each ticket.
SELECT
    t.ticket_id,
    t.title,
    MAX(l.created_at) AS latest_log_time
FROM tickets t
JOIN ticket_logs l ON t.ticket_id = l.ticket_id
GROUP BY t.ticket_id, t.title
ORDER BY latest_log_time DESC;


-- 14. High and critical open issues
-- Shows urgent unresolved tickets.
SELECT
    ticket_id,
    title,
    status,
    priority,
    created_at
FROM tickets
WHERE status IN ('Open', 'In Progress', 'Escalated')
  AND priority IN ('High', 'Critical')
ORDER BY priority, created_at;