-- ============================================================
-- Enterprise Service Management SQL Analytics
-- Data Analysis
-- ============================================================


-- ============================================================
-- Q1: How many tickets are currently in each status?
-- ============================================================

SELECT
    ts.ticket_status_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN ticket_statuses ts
    ON t.ticket_status_id = ts.ticket_status_id
GROUP BY ts.ticket_status_name
ORDER BY ticket_count DESC;

-- ============================================================
-- Q2: How many tickets were created at each priority level?
-- ============================================================

SELECT
    tp.ticket_priority_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
GROUP BY tp.ticket_priority_name
ORDER BY ticket_count DESC;

-- ============================================================
-- Q3: Which teams have received the most tickets?
-- ============================================================

SELECT
    COALESCE(tm.team_name, 'Unassigned') AS team_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
LEFT JOIN teams tm
    ON t.assigned_team_id = tm.team_id
GROUP BY COALESCE(tm.team_name, 'Unassigned')
ORDER BY ticket_count DESC;

-- ============================================================
-- Q4: Which issue categories generate the most tickets?
-- ============================================================

SELECT
    ic.issue_category_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN issue_categories ic
    ON t.issue_category_id = ic.issue_category_id
GROUP BY ic.issue_category_name
ORDER BY ticket_count DESC;

-- ============================================================
-- Q5: Which configuration item types generate the most tickets?
-- ============================================================

SELECT
    ci.configuration_item_type,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN configuration_items ci
    ON t.configuration_item_id = ci.configuration_item_id
GROUP BY ci.configuration_item_type
ORDER BY ticket_count DESC;

-- ============================================================
-- Q6: What is the average resolution time for tickets by assigned team?
-- ============================================================

SELECT
    COALESCE(tm.team_name, 'Unassigned') AS team_name,
    AVG(t.resolved_at - t.created_at) AS avg_resolution_time
FROM tickets t
LEFT JOIN teams tm
    ON t.assigned_team_id = tm.team_id
WHERE t.resolved_at IS NOT NULL
GROUP BY COALESCE(tm.team_name, 'Unassigned')
ORDER BY avg_resolution_time ASC;

-- ============================================================
-- Q7: For each resolved ticket, determine whether it met its resolution target.
-- ============================================================

SELECT
    t.issue_title,
    tp.ticket_priority_name AS priority,
    t.resolved_at - t.created_at AS actual_resolution_time,
    tp.target_resolution_time,
    CASE
        WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
            THEN 'Met Target'
        ELSE 'Missed Target'
    END AS sla_result
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL
ORDER BY t.resolved_at DESC;

-- ============================================================
-- Q8: What percentage of resolved tickets met their resolution SLA?
-- ============================================================

SELECT
    ROUND(
        COUNT(
            CASE
                WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
                THEN 1
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS percentage_met_sla
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL;

-- ============================================================
-- Q9: What is the resolution SLA compliance percentage for each priority?
-- ============================================================

SELECT
    tp.ticket_priority_name AS priority,
    COUNT(*) AS resolved_tickets,
    COUNT(
        CASE
            WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
            THEN 1
        END
    ) AS met_sla,
    ROUND(
        COUNT(
            CASE
                WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
                THEN 1
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS sla_compliance_pct
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL
GROUP BY tp.ticket_priority_name
ORDER BY sla_compliance_pct DESC;

-- ============================================================
-- Q10: Write the final SELECT statement to return all rows from the CTE, ordered by actual_resolution_time from longest to shortest.
-- ============================================================

WITH resolved_ticket_sla AS (
    SELECT
        t.ticket_id,
        tp.ticket_priority_name AS priority,
        t.resolved_at - t.created_at AS actual_resolution_time,
        tp.target_resolution_time,
        CASE
            WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
                THEN 1
            ELSE 0
        END AS met_sla
    FROM tickets t
    JOIN ticket_priorities tp
        ON t.ticket_priority_id = tp.ticket_priority_id
    WHERE t.resolved_at IS NOT NULL
)
SELECT *
FROM resolved_ticket_sla
ORDER BY actual_resolution_time DESC;

-- ============================================================
-- Q11: Using a CTE, summarize met and missed SLA counts by priority.
-- ============================================================

WITH resolved_ticket_sla AS (
    SELECT
        t.ticket_id,
        tp.ticket_priority_name AS priority,
        t.resolved_at - t.created_at AS actual_resolution_time,
        tp.target_resolution_time,
        CASE
            WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
                THEN 1
            ELSE 0
        END AS met_sla
    FROM tickets t
    JOIN ticket_priorities tp
        ON t.ticket_priority_id = tp.ticket_priority_id
    WHERE t.resolved_at IS NOT NULL
)
SELECT
    priority,
    COUNT(*) AS resolved_tickets,
    SUM(met_sla) AS met_sla,
    COUNT(*) - SUM(met_sla) AS missed_sla,
    ROUND(
        SUM(met_sla) * 100.0 / COUNT(*),
        2
    ) AS sla_compliance_pct
FROM resolved_ticket_sla
GROUP BY priority
ORDER BY sla_compliance_pct DESC;

-- ============================================================
-- Q12: Rank resolved tickets by resolution time within each priority. Within each priority level, which resolved tickets took the longest to resolve?
-- ============================================================

SELECT
    t.issue_title,
    tp.ticket_priority_name AS priority,
    t.resolved_at - t.created_at AS actual_resolution_time,
    ROW_NUMBER() OVER (
        PARTITION BY tp.ticket_priority_name
        ORDER BY t.resolved_at - t.created_at DESC
    ) AS resolution_rank
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL
ORDER BY
    priority,
    resolution_rank;

-- ============================================================
-- Q13: For each resolved ticket, show its resolution time and the average resolution time for its priority, while keeping every individual ticket row visible.
-- ============================================================

SELECT
    t.issue_title,
    tp.ticket_priority_name AS priority,
    t.resolved_at - t.created_at AS actual_resolution_time,
    AVG(t.resolved_at - t.created_at) OVER (
        PARTITION BY tp.ticket_priority_name
    ) AS priority_avg_resolution_time
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL
ORDER BY
    priority,
    actual_resolution_time DESC;

-- ============================================================
-- Q14: For each resolved ticket, show whether its resolution time was above or below the average resolution time for its priority.
-- ============================================================

WITH ticket_resolution_analysis AS (
    SELECT
        t.issue_title,
        tp.ticket_priority_name AS priority,
        t.resolved_at - t.created_at AS actual_resolution_time,
        AVG(t.resolved_at - t.created_at) OVER (
            PARTITION BY tp.ticket_priority_name
        ) AS priority_avg_resolution_time
    FROM tickets t
    JOIN ticket_priorities tp
        ON t.ticket_priority_id = tp.ticket_priority_id
    WHERE t.resolved_at IS NOT NULL
)
SELECT
    issue_title,
    priority,
    actual_resolution_time,
    priority_avg_resolution_time,
    CASE
        WHEN actual_resolution_time <= priority_avg_resolution_time
            THEN 'Below or Equal to Average'
        ELSE 'Above Average'
    END AS performance_vs_priority_average
FROM ticket_resolution_analysis
ORDER BY
    priority,
    actual_resolution_time DESC;

-- ============================================================
-- Q15: For each resolved ticket, show whether its resolution time was above or below the average resolution time for its priority. Within each priority, how did a ticket's resolution time compare with the previously resolved ticket?
-- ============================================================

SELECT
    t.issue_title,
    tp.ticket_priority_name AS priority,
    t.resolved_at,
    t.resolved_at - t.created_at AS actual_resolution_time,
    LAG(t.resolved_at - t.created_at) OVER (
        PARTITION BY tp.ticket_priority_name
        ORDER BY t.resolved_at
    ) AS previous_resolution_time
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL
ORDER BY 
    t.resolved_at, 
    t.ticket_id;

-- ============================================================
-- Q16: How many tickets were created each month?
-- ============================================================

SELECT
    DATE_TRUNC('month', t.created_at) AS month,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
GROUP BY DATE_TRUNC('month', t.created_at)
ORDER BY month;

-- ============================================================
-- Q17: Which unresolved tickets have been open the longest?
-- ============================================================

SELECT
    t.issue_title,
    tp.ticket_priority_name AS priority,
    ts.ticket_status_name AS status,
    COALESCE(tm.team_name, 'Unassigned') AS assigned_team,
    t.created_at,
    NOW() - t.created_at AS ticket_age
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
JOIN ticket_statuses ts
    ON t.ticket_status_id = ts.ticket_status_id
LEFT JOIN teams tm
    ON t.assigned_team_id = tm.team_id
WHERE ts.is_closed_status = FALSE
ORDER BY ticket_age DESC;

-- ============================================================
-- Q18: Which issue types have more than 2 tickets?
-- ============================================================

SELECT
    it.issue_type_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN issue_types it
    ON t.issue_type_id = it.issue_type_id
GROUP BY it.issue_type_name
HAVING COUNT(t.ticket_id) >2
ORDER BY ticket_count DESC;

-- ============================================================
-- Q19: Which assigned teams have more than 3 unresolved tickets?
-- ============================================================

SELECT
    tm.team_name,
    COUNT(t.ticket_id) AS unresolved_ticket_count
FROM tickets t
JOIN teams tm
    ON t.assigned_team_id = tm.team_id
WHERE t.ticket_status_id IN (
    SELECT ticket_status_id
    FROM ticket_statuses
    WHERE is_closed_status = FALSE
)
GROUP BY tm.team_name
HAVING COUNT(t.ticket_id) > 3
ORDER BY unresolved_ticket_count DESC;

-- ============================================================
-- Q20: Which resolved tickets took longer than the average
-- resolution time across all resolved tickets?
-- ============================================================

SELECT
    t.issue_title,
    t.resolved_at - t.created_at AS actual_resolution_time
FROM tickets t
WHERE t.resolved_at IS NOT NULL
  AND t.resolved_at - t.created_at > (
      SELECT AVG(t2.resolved_at - t2.created_at)
      FROM tickets t2
      WHERE t2.resolved_at IS NOT NULL
  )
ORDER BY actual_resolution_time DESC;

-- ============================================================
-- Q21: Which agents have resolved more tickets than the
-- average number resolved by agents on their assigned team?
-- ============================================================

SELECT
    a.first_name || ' ' || a.last_name AS assigned_agent,
    tm.team_name,
    COUNT(t.ticket_id) AS resolved_ticket_count
FROM tickets t
JOIN users a
    ON t.assigned_agent_id = a.user_id
JOIN teams tm
    ON t.assigned_team_id = tm.team_id
WHERE t.resolved_at IS NOT NULL
GROUP BY
    a.user_id,
    a.first_name,
    a.last_name,
    tm.team_id,
    tm.team_name
HAVING COUNT(t.ticket_id) > (
    SELECT AVG(agent_ticket_count)
    FROM (
        SELECT
            t2.assigned_agent_id,
            COUNT(*) AS agent_ticket_count
        FROM tickets t2
        WHERE t2.resolved_at IS NOT NULL
          AND t2.assigned_agent_id IS NOT NULL
          AND t2.assigned_team_id = tm.team_id
        GROUP BY t2.assigned_agent_id
    ) team_agent_counts
)
ORDER BY
    tm.team_name,
    resolved_ticket_count DESC;

-- ============================================================
-- Q22: Which teams currently have at least one unresolved
-- Critical ticket?
-- ============================================================

SELECT
    tm.team_name
FROM teams tm
WHERE EXISTS (
    SELECT 1
    FROM tickets t
    JOIN ticket_priorities tp
        ON t.ticket_priority_id = tp.ticket_priority_id
    JOIN ticket_statuses ts
        ON t.ticket_status_id = ts.ticket_status_id
    WHERE t.assigned_team_id = tm.team_id
      AND tp.ticket_priority_name = 'Critical'
      AND ts.is_closed_status = FALSE
)
ORDER BY tm.team_name;

-- ============================================================
-- Q23: Which users have never submitted a ticket?
-- ============================================================

SELECT
    u.first_name || ' ' || u.last_name AS user_name,
    u.department,
    u.platform_role
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM tickets t
    WHERE t.requestor_id = u.user_id
)
ORDER BY
    u.last_name,
    u.first_name;