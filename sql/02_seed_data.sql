-- ============================================================
-- Enterprise Service Management SQL Analytics
-- Seed Data
-- ============================================================

BEGIN;


-- ============================================================
-- Ticket Statuses
-- ============================================================

INSERT INTO ticket_statuses (
    ticket_status_name,
    is_closed_status
)
VALUES
    ('Submitted', FALSE),
    ('Acknowledged', FALSE),
    ('In Progress', FALSE),
    ('Resolved', TRUE),
    ('Closed', TRUE),
    ('On Hold', FALSE),
    ('Cancelled', TRUE);


-- ============================================================
-- Ticket Priorities
-- ============================================================

INSERT INTO ticket_priorities (
    ticket_priority_name,
    target_response_time,
    target_resolution_time
)
VALUES
    ('Low', INTERVAL '24 hours', INTERVAL '7 days'),
    ('Medium', INTERVAL '12 hours', INTERVAL '3 days'),
    ('High', INTERVAL '4 hours', INTERVAL '1 day'),
    ('Critical', INTERVAL '1 hour', INTERVAL '4 hours');


-- ============================================================
-- Issue Categories
-- ============================================================

INSERT INTO issue_categories (
    issue_category_name,
    status
)
VALUES
    ('Account Management', TRUE),
    ('Access Management', TRUE),
    ('Hardware', TRUE),
    ('Software', TRUE),
    ('Network and Connectivity', TRUE),
    ('Business Applications', TRUE),
    ('Service Outages', TRUE),
    ('Security', TRUE),
    ('Facilities', TRUE),
    ('General Service Request', TRUE);


-- ============================================================
-- Issue Types
-- ============================================================

INSERT INTO issue_types (
    issue_type_name,
    status
)
VALUES
    ('Password Reset', TRUE),
    ('Account Lockout', TRUE),
    ('Account Provisioning', TRUE),

    ('Permission Change', TRUE),
    ('Access Removal', TRUE),
    ('Elevated Access Request', TRUE),

    ('Device Failure', TRUE),
    ('Peripheral Issue', TRUE),
    ('Hardware Replacement', TRUE),

    ('Software Installation', TRUE),
    ('Software Error', TRUE),
    ('Software Update Request', TRUE),

    ('Network Connectivity Issue', TRUE),
    ('Wireless Connectivity Issue', TRUE),
    ('Remote Access Issue', TRUE),

    ('Application Error', TRUE),
    ('Application Access Request', TRUE),
    ('Application Configuration Request', TRUE),

    ('Complete Service Outage', TRUE),
    ('Service Degradation', TRUE),
    ('Intermittent Service Disruption', TRUE),

    ('Suspected Phishing', TRUE),
    ('Security Incident', TRUE),
    ('Suspicious Account Activity', TRUE),

    ('HVAC Issue', TRUE),
    ('Electrical Issue', TRUE),
    ('Facilities Repair Request', TRUE),

    ('Information Request', TRUE),
    ('New Service Request', TRUE),
    ('General Assistance Request', TRUE);


-- ============================================================
-- Teams
-- ============================================================

INSERT INTO teams (
    team_name
)
VALUES
    ('IT Support'),
    ('Network Operations'),
    ('Cybersecurity'),
    ('Facilities Management'),
    ('Business Applications Support');


-- ============================================================
-- Configuration Items
-- ============================================================

INSERT INTO configuration_items (
    configuration_item_name,
    configuration_item_type,
    configuration_item_status
)
VALUES
    ('Corporate Email Service', 'Service', 'Active'),
    ('Production Database Cluster', 'Database', 'Active'),
    ('Customer Web Portal', 'Application', 'Maintenance'),
    ('Core Network', 'Network', 'Active'),
    ('Perimeter Firewall Service', 'Network', 'Active'),
    ('Remote Access VPN', 'Service', 'Active'),
    ('Cloud Storage Service', 'Service', 'Active'),
    ('Collaboration Platform', 'Application', 'Active'),
    ('Enterprise Backup Service', 'Service', 'Maintenance'),
    ('Infrastructure Monitoring Platform', 'Application', 'Active'),
    ('Security Information and Event Management', 'Security System', 'Active'),
    ('Identity and Access Management Service', 'Service', 'Active'),
    ('Virtualization Platform', 'Platform', 'Active'),
    ('Email Security Service', 'Security System', 'Active'),
    ('Intrusion Detection Service', 'Security System', 'Retired'),
    ('Intrusion Prevention Service', 'Security System', 'Active'),
    ('HVAC Management System', 'Facility System', 'Maintenance'),
    ('Finance Management System', 'Business Application', 'Active'),
    ('Human Resources Management System', 'Business Application', 'Active'),
    ('Enterprise Service Management Platform', 'Business Application', 'Active');


-- ============================================================
-- Users
-- ============================================================

INSERT INTO users (
    first_name,
    last_name,
    email_address,
    department,
    platform_role
)
VALUES
    ('John', 'Doe', 'jdoe@acme.com', 'Information Technology', 'Admin'),
    ('Jane', 'Smith', 'jsmith@acme.com', 'Information Technology', 'Agent'),
    ('Marcus', 'Lee', 'mlee@acme.com', 'Information Technology', 'Agent'),
    ('Elena', 'Garcia', 'egarcia@acme.com', 'Information Technology', 'Agent'),
    ('David', 'Chen', 'dchen@acme.com', 'Information Technology', 'Agent'),
    ('Rachel', 'Brooks', 'rbrooks@acme.com', 'Facilities', 'Agent'),

    ('Amanda', 'Turner', 'aturner@acme.com', 'Finance', 'User'),
    ('Michael', 'Reed', 'mreed@acme.com', 'Finance', 'User'),
    ('Priya', 'Patel', 'ppatel@acme.com', 'Human Resources', 'User'),
    ('Daniel', 'Wilson', 'dwilson@acme.com', 'Human Resources', 'User'),
    ('Sophia', 'Martinez', 'smartinez@acme.com', 'Operations', 'User'),
    ('Kevin', 'Nguyen', 'knguyen@acme.com', 'Operations', 'User'),
    ('Olivia', 'Thompson', 'othompson@acme.com', 'Sales', 'User'),
    ('Ethan', 'Clark', 'eclark@acme.com', 'Sales', 'User'),
    ('Maya', 'Robinson', 'mrobinson@acme.com', 'Marketing', 'User'),
    ('Noah', 'Walker', 'nwalker@acme.com', 'Marketing', 'User'),
    ('Grace', 'Kim', 'gkim@acme.com', 'Legal', 'User'),
    ('Lucas', 'Evans', 'levans@acme.com', 'Procurement', 'User'),
    ('Chloe', 'Bennett', 'cbennett@acme.com', 'Customer Operations', 'User'),
    ('Isaac', 'Foster', 'ifoster@acme.com', 'Executive Administration', 'User');


-- ============================================================
-- Team Memberships
-- ============================================================

INSERT INTO team_memberships (
    team_id,
    user_id
)
SELECT
    t.team_id,
    u.user_id
FROM (
    VALUES
        ('IT Support', 'jsmith@acme.com'),
        ('IT Support', 'mlee@acme.com'),
        ('IT Support', 'jdoe@acme.com'),
        ('IT Support', 'egarcia@acme.com'),

        ('Business Applications Support', 'egarcia@acme.com'),

        ('Network Operations', 'dchen@acme.com'),

        ('Facilities Management', 'rbrooks@acme.com'),

        ('Cybersecurity', 'jdoe@acme.com')
) AS membership(team_name, email_address)
JOIN teams t
    ON t.team_name = membership.team_name
JOIN users u
    ON LOWER(u.email_address) = LOWER(membership.email_address);


-- ============================================================
-- Tickets
-- ============================================================

INSERT INTO tickets (
    issue_title,
    issue_description,
    ticket_status_id,
    ticket_priority_id,
    issue_category_id,
    issue_type_id,
    configuration_item_id,
    requestor_id,
    assigned_agent_id,
    assigned_team_id,
    created_at,
    modified_at,
    resolved_at,
    closed_at
)
SELECT
    seed.issue_title,
    seed.issue_description,
    ts.ticket_status_id,
    tp.ticket_priority_id,
    ic.issue_category_id,
    it.issue_type_id,
    ci.configuration_item_id,
    requestor.user_id,
    agent.user_id,
    team.team_id,
    seed.created_at,
    seed.modified_at,
    seed.resolved_at,
    seed.closed_at
FROM (
    VALUES
        (
            'Unable to access corporate email',
            'User receives an authentication error when signing in to corporate email.',
            'Resolved',
            'Medium',
            'Account Management',
            'Account Lockout',
            'Corporate Email Service',
            'aturner@acme.com',
            'jsmith@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-07-20 08:15:00-05',
            TIMESTAMPTZ '2026-07-20 11:40:00-05',
            TIMESTAMPTZ '2026-07-20 11:40:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'VPN connection unavailable',
            'Remote employee cannot establish a VPN connection from home.',
            'Closed',
            'High',
            'Network and Connectivity',
            'Remote Access Issue',
            'Remote Access VPN',
            'ppatel@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-07-21 07:30:00-05',
            TIMESTAMPTZ '2026-07-22 10:00:00-05',
            TIMESTAMPTZ '2026-07-22 09:00:00-05',
            TIMESTAMPTZ '2026-07-22 10:00:00-05'
        ),

        (
            'Request access to finance application',
            'User requires access to the finance management system for monthly reporting duties.',
            'Resolved',
            'Low',
            'Access Management',
            'Application Access Request',
            'Finance Management System',
            'mreed@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-22 10:00:00-05',
            TIMESTAMPTZ '2026-07-24 14:00:00-05',
            TIMESTAMPTZ '2026-07-24 14:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Possible phishing email received',
            'User received an unexpected message requesting account credentials.',
            'Closed',
            'Critical',
            'Security',
            'Suspected Phishing',
            'Email Security Service',
            'smartinez@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-07-23 13:10:00-05',
            TIMESTAMPTZ '2026-07-23 15:00:00-05',
            TIMESTAMPTZ '2026-07-23 14:45:00-05',
            TIMESTAMPTZ '2026-07-23 15:00:00-05'
        ),

        (
            'Conference area too warm',
            'Conference area temperature remains above the configured set point.',
            'In Progress',
            'Medium',
            'Facilities',
            'HVAC Issue',
            'HVAC Management System',
            'othompson@acme.com',
            'rbrooks@acme.com',
            'Facilities Management',
            TIMESTAMPTZ '2026-08-05 09:20:00-05',
            TIMESTAMPTZ '2026-08-06 08:30:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Collaboration platform loading slowly',
            'Multiple users report significant delays when opening shared workspaces.',
            'Resolved',
            'High',
            'Business Applications',
            'Application Error',
            'Collaboration Platform',
            'knguyen@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-28 08:00:00-05',
            TIMESTAMPTZ '2026-07-29 12:30:00-05',
            TIMESTAMPTZ '2026-07-29 12:30:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'IAM service unavailable',
            'Users are unable to authenticate to multiple enterprise applications.',
            'Closed',
            'Critical',
            'Service Outages',
            'Complete Service Outage',
            'Identity and Access Management Service',
            'gkim@acme.com',
            'jdoe@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-08-01 07:45:00-05',
            TIMESTAMPTZ '2026-08-01 10:20:00-05',
            TIMESTAMPTZ '2026-08-01 10:00:00-05',
            TIMESTAMPTZ '2026-08-01 10:20:00-05'
        ),

        (
            'Need software installed',
            'User requires an approved reporting application installed for a new assignment.',
            'Acknowledged',
            'Low',
            'Software',
            'Software Installation',
            'Enterprise Service Management Platform',
            'cbennett@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-08-08 14:00:00-05',
            TIMESTAMPTZ '2026-08-08 15:10:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Database reporting errors',
            'Scheduled finance reports are failing with database connection errors.',
            'On Hold',
            'High',
            'Business Applications',
            'Application Error',
            'Production Database Cluster',
            'levans@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-08-07 11:30:00-05',
            TIMESTAMPTZ '2026-08-08 09:45:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'General question about cloud storage',
            'User needs information about approved locations for storing project documentation.',
            'Submitted',
            'Low',
            'General Service Request',
            'Information Request',
            'Cloud Storage Service',
            'nwalker@acme.com',
            NULL,
            NULL,
            TIMESTAMPTZ '2026-08-09 10:15:00-05',
            TIMESTAMPTZ '2026-08-09 10:15:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        )
) AS seed (
    issue_title,
    issue_description,
    status_name,
    priority_name,
    category_name,
    issue_type_name,
    configuration_item_name,
    requestor_email,
    agent_email,
    team_name,
    created_at,
    modified_at,
    resolved_at,
    closed_at
)
JOIN ticket_statuses ts
    ON ts.ticket_status_name = seed.status_name
JOIN ticket_priorities tp
    ON tp.ticket_priority_name = seed.priority_name
JOIN issue_categories ic
    ON ic.issue_category_name = seed.category_name
JOIN issue_types it
    ON it.issue_type_name = seed.issue_type_name
JOIN configuration_items ci
    ON ci.configuration_item_name = seed.configuration_item_name
JOIN users requestor
    ON LOWER(requestor.email_address) = LOWER(seed.requestor_email)
LEFT JOIN users agent
    ON LOWER(agent.email_address) = LOWER(seed.agent_email)
LEFT JOIN teams team
    ON team.team_name = seed.team_name;


COMMIT;