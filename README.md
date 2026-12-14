# support_ticket_queries.sql
# Customer Support Ticket Analysis (SQL)

## Tools
PostgreSQL, pgAdmin

## What this project does
Analyzes customer support tickets — status counts, category and priority breakdown, resolution speed, and open tickets needing attention.

## The 6 Queries
1. Total tickets by status
2. Tickets by category and priority
3. Average resolution days by category (closed tickets)
4. Fast / Normal / Slow resolution flag (CASE WHEN)
5. Busiest category (RANK window function)
6. Open and In Progress tickets with running count

## Insights
- Closed, Open, and In Progress statuses tracked
- Billing, Technical, and Product categories compared
- Resolution speed flagged as Fast (≤2 days), Normal (≤4 days), Slow (>4 days)
- Open tickets listed by priority for follow-up
