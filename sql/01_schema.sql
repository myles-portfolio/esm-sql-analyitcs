-- ============================================================
-- Enterprise Service Management SQL Analytics
-- Schema Definition
-- ============================================================


-- ============================================================
-- Users
-- ============================================================

CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    status BOOLEAN NOT NULL DEFAULT TRUE,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    department VARCHAR(255) NOT NULL,
    platform_role VARCHAR(50) NOT NULL
        CHECK (platform_role IN ('Admin', 'Agent', 'User')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(first_name) <> ''),
    CHECK (BTRIM(last_name) <> ''),
    CHECK (BTRIM(email_address) <> ''),
    CHECK (BTRIM(department) <> '')
);

CREATE UNIQUE INDEX uq_users_email_lower
    ON users (LOWER(email_address));


-- ============================================================
-- Teams
-- ============================================================

CREATE TABLE teams (
    team_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    team_name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(team_name) <> '')
);


-- ============================================================
-- Team Memberships
-- ============================================================

CREATE TABLE team_memberships (
    team_id INT NOT NULL
        REFERENCES teams(team_id)
        ON DELETE CASCADE,

    user_id UUID NOT NULL
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    PRIMARY KEY (team_id, user_id)
);


-- ============================================================
-- Configuration Items
-- ============================================================

CREATE TABLE configuration_items (
    configuration_item_id INT PRIMARY KEY
        GENERATED ALWAYS AS IDENTITY,

    configuration_item_name VARCHAR(255) NOT NULL UNIQUE,
    configuration_item_type VARCHAR(50) NOT NULL,

    configuration_item_status VARCHAR(50) NOT NULL
        CHECK (
            configuration_item_status IN (
                'Active',
                'Inactive',
                'Maintenance',
                'Retired'
            )
        ),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(configuration_item_name) <> ''),
    CHECK (BTRIM(configuration_item_type) <> '')
);


-- ============================================================
-- Issue Categories
-- ============================================================

CREATE TABLE issue_categories (
    issue_category_id INT PRIMARY KEY
        GENERATED ALWAYS AS IDENTITY,

    issue_category_name VARCHAR(255) NOT NULL UNIQUE,
    status BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(issue_category_name) <> '')
);


-- ============================================================
-- Issue Types
-- ============================================================

CREATE TABLE issue_types (
    issue_type_id INT PRIMARY KEY
        GENERATED ALWAYS AS IDENTITY,

    issue_type_name VARCHAR(255) NOT NULL UNIQUE,
    status BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(issue_type_name) <> '')
);


-- ============================================================
-- Ticket Statuses
-- ============================================================

CREATE TABLE ticket_statuses (
    ticket_status_id INT PRIMARY KEY
        GENERATED ALWAYS AS IDENTITY,

    ticket_status_name VARCHAR(255) NOT NULL UNIQUE,
    is_closed_status BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(ticket_status_name) <> '')
);


-- ============================================================
-- Ticket Priorities
-- ============================================================

CREATE TABLE ticket_priorities (
    ticket_priority_id INT PRIMARY KEY
        GENERATED ALWAYS AS IDENTITY,

    ticket_priority_name VARCHAR(255) NOT NULL UNIQUE,
    target_response_time INTERVAL NOT NULL,
    target_resolution_time INTERVAL NOT NULL,
    status BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CHECK (BTRIM(ticket_priority_name) <> ''),
    CHECK (target_response_time > INTERVAL '0 seconds'),
    CHECK (target_resolution_time > INTERVAL '0 seconds'),
    CHECK (target_response_time <= target_resolution_time)
);


-- ============================================================
-- Tickets
-- ============================================================

CREATE TABLE tickets (
    ticket_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    issue_title VARCHAR(255) NOT NULL,
    issue_description TEXT NOT NULL,

    ticket_status_id INT NOT NULL
        REFERENCES ticket_statuses(ticket_status_id)
        ON DELETE RESTRICT,

    ticket_priority_id INT NOT NULL
        REFERENCES ticket_priorities(ticket_priority_id)
        ON DELETE RESTRICT,

    issue_category_id INT NOT NULL
        REFERENCES issue_categories(issue_category_id)
        ON DELETE RESTRICT,

    issue_type_id INT NOT NULL
        REFERENCES issue_types(issue_type_id)
        ON DELETE RESTRICT,

    configuration_item_id INT NOT NULL
        REFERENCES configuration_items(configuration_item_id)
        ON DELETE RESTRICT,

    requestor_id UUID NOT NULL
        REFERENCES users(user_id)
        ON DELETE RESTRICT,

    assigned_agent_id UUID
        REFERENCES users(user_id)
        ON DELETE SET NULL,

    assigned_team_id INT
        REFERENCES teams(team_id)
        ON DELETE SET NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    modified_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMPTZ,
    closed_at TIMESTAMPTZ,

    CHECK (BTRIM(issue_title) <> ''),
    CHECK (BTRIM(issue_description) <> ''),
    CHECK (modified_at >= created_at),
    CHECK (resolved_at IS NULL OR resolved_at >= created_at),
    CHECK (closed_at IS NULL OR closed_at >= created_at),
    CHECK (
        closed_at IS NULL
        OR resolved_at IS NULL
        OR closed_at >= resolved_at
    )
);


-- ============================================================
-- Automatic Ticket Modification Timestamp
-- ============================================================

CREATE OR REPLACE FUNCTION set_ticket_modified_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.modified_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_tickets_set_modified_at
BEFORE UPDATE ON tickets
FOR EACH ROW
EXECUTE FUNCTION set_ticket_modified_at();