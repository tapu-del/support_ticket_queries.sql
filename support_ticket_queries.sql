Query 1 — Total tickets by status:

sql
SELECT status, COUNT(*) AS ticket_count
FROM support_tickets
GROUP BY status
ORDER BY ticket_count DESC;
Query 2 — Tickets by category and priority:

sql
SELECT category, priority, COUNT(*) AS ticket_count
FROM support_tickets
GROUP BY category, priority
ORDER BY category, ticket_count DESC;
Query 3 — Average resolution days by category (closed tickets only):

sql
SELECT category, ROUND(AVG(resolution_days), 2) AS avg_resolution_days
FROM support_tickets
WHERE status = 'Closed'
GROUP BY category
ORDER BY avg_resolution_days DESC;

Query 4 — Fast vs Slow resolution flag (CASE WHEN):

sql
SELECT ticket_id, customer_name, category, resolution_days,
       CASE
           WHEN resolution_days <= 2 THEN 'Fast'
           WHEN resolution_days <= 4 THEN 'Normal'
           ELSE 'Slow'
       END AS resolution_flag
FROM support_tickets
WHERE status = 'Closed'
ORDER BY resolution_days DESC;

Query 5 — Busiest category (Window function RANK):

sql
SELECT category, COUNT(*) AS ticket_count,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS category_rank
FROM support_tickets
GROUP BY category;
Query 6 — Open and In Progress tickets needing attention (with running count):

sql
SELECT ticket_id, customer_name, category, priority, status,
       COUNT(*) OVER (ORDER BY priority) AS running_count
FROM support_tickets
WHERE status IN ('Open', 'In Progress')
ORDER BY priority, ticket_date;