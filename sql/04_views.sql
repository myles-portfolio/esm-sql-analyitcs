-- ============================================================
-- Enterprise Service Management SQL Analytics
-- Views
-- ============================================================

-- ============================================================
-- V1: Ticket Details
-- Provides a flattened, human-readable view of ticket records.
-- ============================================================

CREATE OR REPLACE VIEW vw_ticket_details AS
SELECT
    t.ticket_id,
    t.issue_title,
    t.issue_description,
    ts.ticket_status_name AS status,
    tp.ticket_priority_name AS priority,
    ic.issue_category_name AS issue_category,
    it.issue_type_name AS issue_type,
    ci.configuration_item_name AS configuration_item,
    ci.configuration_item_type,
    r.first_name || ' ' || r.last_name AS requestor,
    r.department AS requestor_department,
    a.first_name || ' ' || a.last_name AS assigned_agent,
    tm.team_name AS assigned_team,
    t.created_at,
    t.modified_at,
    t.resolved_at,
    t.closed_at
FROM tickets t
JOIN ticket_statuses ts
    ON t.ticket_status_id = ts.ticket_status_id
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
JOIN issue_categories ic
    ON t.issue_category_id = ic.issue_category_id
JOIN issue_types it
    ON t.issue_type_id = it.issue_type_id
JOIN configuration_items ci
    ON t.configuration_item_id = ci.configuration_item_id
JOIN users r
    ON t.requestor_id = r.user_id
LEFT JOIN users a
    ON t.assigned_agent_id = a.user_id
LEFT JOIN teams tm
    ON t.assigned_team_id = tm.team_id;

-- ============================================================
-- V2: Resolved Ticket SLA
-- Provides resolution duration and SLA compliance for resolved tickets.
-- ============================================================

CREATE OR REPLACE VIEW vw_resolved_ticket_sla AS
SELECT
    t.ticket_id,
    t.issue_title,
    tp.ticket_priority_name AS priority,
    t.resolved_at - t.created_at AS actual_resolution_time,
    tp.target_resolution_time,
    CASE
        WHEN t.resolved_at - t.created_at <= tp.target_resolution_time
            THEN 'Met Target'
        ELSE 'Missed Target'
    END AS sla_result,
    t.resolved_at
FROM tickets t
JOIN ticket_priorities tp
    ON t.ticket_priority_id = tp.ticket_priority_id
WHERE t.resolved_at IS NOT NULL;

-- ============================================================
-- V3: Active Backlog
-- Provides unresolved ticket age, priority, status, and assignment.
-- ============================================================

CREATE OR REPLACE VIEW vw_active_backlog AS
SELECT
    t.ticket_id,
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
WHERE ts.is_closed_status = FALSE;