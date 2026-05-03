# IT Support Ticket System — SQL Project

A SQL portfolio project simulating a real-world IT support ticketing system. Built with PostgreSQL to practice data modeling, relational design, and analytical querying in an IT support context.

---

## Project Overview

This project models how a company's internal IT support process works:

- Employees submit tickets when they encounter a problem
- Support agents are assigned to investigate and resolve them
- Every action is tracked through ticket logs
- Management can query the data to monitor workload, performance, and recurring issues

The scenario is intentionally realistic — the tables, data, and queries mirror what you would actually work with in an IT support environment.

---

## Database Structure

```
users             — employees who report issues
agents            — support staff who handle tickets
ticket_categories — types of problems (Login, Network, Hardware, etc.)
tickets           — the core table: each reported issue
ticket_logs       — action history for every ticket
```

### Entity Relationships

```
users ──< tickets >── agents
              │
       ticket_categories
              │
         ticket_logs
```

- Each ticket belongs to one user and is assigned to one agent
- Each ticket belongs to one category
- Each ticket can have multiple log entries

---

## Files

| File | Description |
|------|-------------|
| `schema.sql` | Creates all tables with primary and foreign keys |
| `seed_data.sql` | Inserts realistic fake data (10 users, 3 agents, 7 categories, 20 tickets, 13 logs) |
| `queries.sql` | 14 SQL queries demonstrating real support use cases |

---

## Dataset

- **10 users** across Sales, Finance, HR, Warehouse, IT, and Management
- **3 support agents** at Junior, Mid, and Senior level
- **7 ticket categories** — Login issue, Network problem, Printer issue, Software bug, Database issue, Email problem, Hardware issue
- **20 tickets** with statuses: Open, In Progress, Resolved, Escalated
- **13 ticket logs** tracking actions taken per ticket

---

## SQL Concepts Demonstrated

| Concept | Where used |
|---------|------------|
| `SELECT`, `WHERE`, `ORDER BY` | Filtering open and high-priority tickets |
| `JOIN` | Combining tickets with users, agents, and categories |
| `GROUP BY` + `COUNT` | Tickets per status, priority, agent, category |
| `AVG` + `EXTRACT` | Average resolution time in hours |
| Date/time filtering | Finding tickets unresolved after 24 hours |
| Aggregate functions | Agent workload, user activity analysis |

---

## Queries

### 1. Show All Tickets

```sql
SELECT * FROM tickets;
```

![](src/1.png)

Basic overview of every ticket in the system. Used to verify data exists and get a feel for the dataset.

---


### 2. Show All Open Tickets

```sql
SELECT * FROM tickets
WHERE status = 'Open'
ORDER BY created_at DESC;
```

![](src/2.png)

Filters only open tickets, sorted from newest to oldest. A support agent would run this first thing in the morning to see what needs attention.

---

### 3. Ticket Details with User and Category

```sql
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
```

![](src/3.png)

Joins three tables — `tickets`, `users`, and `ticket_categories`. Instead of raw IDs, you see the user's full name, their department, and the category name. The most practical day-to-day view.

---

### 4. Tickets Assigned to Each Agent

```sql
SELECT
    t.ticket_id,
    a.first_name || ' ' || a.last_name AS agent_name,
    t.title,
    t.status,
    t.priority
FROM tickets t
JOIN agents a ON t.agent_id = a.agent_id
ORDER BY agent_name;
```

![](src/4.png)

Joins tickets with agents to show who is responsible for what. Useful for a manager checking whether workload is evenly distributed across the team.

---

### 5. Ticket Count by Status

```sql
SELECT 
    status,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY status
ORDER BY total_tickets DESC;
```

![](src/5.png)

Groups tickets by status and counts them. Gives a quick snapshot of the system. How many are open, resolved, in progress, or escalated.

---

### 6. Ticket Count by Priority

```sql
SELECT 
    priority,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY priority
ORDER BY total_tickets DESC;
```

Same as above but grouped by priority. If Critical or High tickets dominate the list, something needs immediate attention.

![](src/6.png)

---

### 7. Most Common Ticket Categories

```sql
SELECT 
    c.category_name,
    COUNT(t.ticket_id) AS total_tickets
FROM tickets t
JOIN ticket_categories c ON t.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_tickets DESC;
```

![](src/7.png)

Shows which types of problems occur most frequently. If "Login issue" keeps topping the list, it might indicate a systemic problem rather than individual user errors.

---

### 8. Users with the Most Reported Tickets

```sql
SELECT
    u.first_name || ' ' || u.last_name AS user_name,
    u.department,
    COUNT(t.ticket_id) AS reported_tickets
FROM users u
JOIN tickets t ON u.user_id = t.user_id
GROUP BY user_name, u.department
ORDER BY reported_tickets DESC;
```

Identifies which users or departments report the most issues. Could indicate poor hardware, insufficient training, or department-specific software problems.

![](src/8.png)

---

### 9. Full Log History for a Specific Ticket

```sql
SELECT
    t.ticket_id,
    t.title,
    l.log_message,
    l.created_at
FROM ticket_logs l
JOIN tickets t ON l.ticket_id = t.ticket_id
WHERE t.ticket_id = 1
ORDER BY l.created_at;
```

![](src/9.png)

Shows the complete action history of a single ticket in chronological order. In practice: you look up what the agent did, when, and in what order — exactly what audit and escalation reviews require.

---

### 10. Average Ticket Resolution Time (in Hours)

```sql
SELECT
    ROUND(AVG(EXTRACT(EPOCH FROM (resolved_at - created_at)) / 3600), 2) AS avg_resolution_hours
FROM tickets
WHERE resolved_at IS NOT NULL;
```

![](src/10.png)

Calculates how long it takes to resolve a ticket on average. `EXTRACT(EPOCH ...)` converts the difference between two timestamps into seconds, which is then divided by 3600 to get hours. Only resolved tickets are included.

---

### 11. Tickets Unresolved After 24 Hours

```sql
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
```

![](src/11.png)

Finds tickets that have been open for more than 24 hours without resolution. Used to identify candidates for escalation — if a ticket sits too long, a senior agent or team lead needs to step in.

---

### 12. Resolved Ticket Count per Agent

```sql
SELECT
    a.first_name || ' ' || a.last_name AS agent_name,
    COUNT(t.ticket_id) AS resolved_tickets
FROM agents a
JOIN tickets t ON a.agent_id = t.agent_id
WHERE t.status = 'Resolved'
GROUP BY agent_name
ORDER BY resolved_tickets DESC;
```

![](src/12.png)

Shows how many tickets each agent has resolved. Useful for tracking productivity — though context matters: a Senior agent handling fewer but more complex tickets may still be the top performer.

---

### 13. Latest Activity per Ticket

```sql
SELECT
    t.ticket_id,
    t.title,
    MAX(l.created_at) AS latest_log_time
FROM tickets t
JOIN ticket_logs l ON t.ticket_id = l.ticket_id
GROUP BY t.ticket_id, t.title
ORDER BY latest_log_time DESC;
```

![](src/13.png)

Shows the most recent log entry for each ticket. If a ticket's `latest_log_time` is far in the past, nobody has touched it recently — a sign it may have been forgotten or deprioritized.

---

### 14. High and Critical Open Issues

```sql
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
```

![](src/14.png)

Combines status and priority filters to surface everything that is urgent and still unresolved. This would be the first query a support team runs every morning.

---

## Tools Used

- PostgreSQL
- pgAdmin 4

---
