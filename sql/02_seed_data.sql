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
        ),
        (
            'Password reset request',
            'User cannot remember the current account password and needs a reset.',
            'Closed',
            'Low',
            'Account Management',
            'Password Reset',
            'Identity and Access Management Service',
            'dwilson@acme.com',
            'jsmith@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-05 08:10:00-05',
            TIMESTAMPTZ '2026-05-05 09:00:00-05',
            TIMESTAMPTZ '2026-05-05 08:55:00-05',
            TIMESTAMPTZ '2026-05-05 09:00:00-05'
        ),

        (
            'User account locked after password attempts',
            'Account became locked following several unsuccessful sign-in attempts.',
            'Closed',
            'Medium',
            'Account Management',
            'Account Lockout',
            'Identity and Access Management Service',
            'eclark@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-06 09:20:00-05',
            TIMESTAMPTZ '2026-05-06 14:30:00-05',
            TIMESTAMPTZ '2026-05-06 14:15:00-05',
            TIMESTAMPTZ '2026-05-06 14:30:00-05'
        ),

        (
            'Provision account for new employee',
            'New employee requires an enterprise account before their first day.',
            'Resolved',
            'Low',
            'Account Management',
            'Account Provisioning',
            'Identity and Access Management Service',
            'ppatel@acme.com',
            'jsmith@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-08 13:00:00-05',
            TIMESTAMPTZ '2026-05-11 10:00:00-05',
            TIMESTAMPTZ '2026-05-11 10:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Access needed for HR reporting',
            'User requires additional reporting permissions in the HR management system.',
            'Closed',
            'Medium',
            'Access Management',
            'Permission Change',
            'Human Resources Management System',
            'ppatel@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-05-12 09:15:00-05',
            TIMESTAMPTZ '2026-05-13 11:00:00-05',
            TIMESTAMPTZ '2026-05-13 10:45:00-05',
            TIMESTAMPTZ '2026-05-13 11:00:00-05'
        ),

        (
            'Remove former contractor access',
            'Access must be removed from enterprise applications for a departing contractor.',
            'Resolved',
            'High',
            'Access Management',
            'Access Removal',
            'Identity and Access Management Service',
            'gkim@acme.com',
            'jdoe@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-14 15:00:00-05',
            TIMESTAMPTZ '2026-05-15 12:00:00-05',
            TIMESTAMPTZ '2026-05-15 12:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Request temporary elevated access',
            'User needs temporary administrative access for a maintenance activity.',
            'Cancelled',
            'High',
            'Access Management',
            'Elevated Access Request',
            'Virtualization Platform',
            'ifoster@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-05-18 10:00:00-05',
            TIMESTAMPTZ '2026-05-18 14:30:00-05',
            NULL::TIMESTAMPTZ,
            TIMESTAMPTZ '2026-05-18 14:30:00-05'
        ),

        (
            'Reporting software crashes at launch',
            'Approved reporting software closes immediately after startup.',
            'Closed',
            'Medium',
            'Software',
            'Software Error',
            'Enterprise Service Management Platform',
            'aturner@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-20 08:30:00-05',
            TIMESTAMPTZ '2026-05-21 10:30:00-05',
            TIMESTAMPTZ '2026-05-21 10:15:00-05',
            TIMESTAMPTZ '2026-05-21 10:30:00-05'
        ),

        (
            'Request latest application update',
            'User needs the approved application updated to the current supported release.',
            'Resolved',
            'Low',
            'Software',
            'Software Update Request',
            'Customer Web Portal',
            'mrobinson@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-05-22 11:00:00-05',
            TIMESTAMPTZ '2026-05-25 09:30:00-05',
            TIMESTAMPTZ '2026-05-25 09:30:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Wireless connection drops frequently',
            'User experiences repeated wireless disconnects during normal work.',
            'Closed',
            'Medium',
            'Network and Connectivity',
            'Wireless Connectivity Issue',
            'Core Network',
            'smartinez@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-05-26 09:10:00-05',
            TIMESTAMPTZ '2026-05-27 16:00:00-05',
            TIMESTAMPTZ '2026-05-27 15:30:00-05',
            TIMESTAMPTZ '2026-05-27 16:00:00-05'
        ),

        (
            'Cannot reach internal services',
            'User can access the internet but cannot reach several internal services.',
            'Resolved',
            'High',
            'Network and Connectivity',
            'Network Connectivity Issue',
            'Core Network',
            'knguyen@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-05-28 07:45:00-05',
            TIMESTAMPTZ '2026-05-28 13:00:00-05',
            TIMESTAMPTZ '2026-05-28 13:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Finance application returning errors',
            'Finance application returns an unexpected error when submitting reports.',
            'Closed',
            'High',
            'Business Applications',
            'Application Error',
            'Finance Management System',
            'aturner@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-06-02 08:15:00-05',
            TIMESTAMPTZ '2026-06-03 14:30:00-05',
            TIMESTAMPTZ '2026-06-03 14:00:00-05',
            TIMESTAMPTZ '2026-06-03 14:30:00-05'
        ),

        (
            'Configure new finance workflow',
            'Finance requests a configuration change to support a revised approval process.',
            'Resolved',
            'Low',
            'Business Applications',
            'Application Configuration Request',
            'Finance Management System',
            'mreed@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-06-04 10:00:00-05',
            TIMESTAMPTZ '2026-06-09 15:00:00-05',
            TIMESTAMPTZ '2026-06-09 15:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Customer portal unavailable',
            'Multiple users report that the customer web portal cannot be reached.',
            'Closed',
            'Critical',
            'Service Outages',
            'Complete Service Outage',
            'Customer Web Portal',
            'cbennett@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-06-08 08:00:00-05',
            TIMESTAMPTZ '2026-06-08 13:15:00-05',
            TIMESTAMPTZ '2026-06-08 13:00:00-05',
            TIMESTAMPTZ '2026-06-08 13:15:00-05'
        ),

        (
            'Cloud storage performance degraded',
            'File uploads and downloads are taking significantly longer than normal.',
            'Resolved',
            'High',
            'Service Outages',
            'Service Degradation',
            'Cloud Storage Service',
            'nwalker@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-06-10 09:30:00-05',
            TIMESTAMPTZ '2026-06-10 18:00:00-05',
            TIMESTAMPTZ '2026-06-10 18:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Intermittent collaboration outages',
            'Collaboration service becomes unavailable for several minutes at a time.',
            'Closed',
            'High',
            'Service Outages',
            'Intermittent Service Disruption',
            'Collaboration Platform',
            'othompson@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-06-12 11:30:00-05',
            TIMESTAMPTZ '2026-06-13 16:30:00-05',
            TIMESTAMPTZ '2026-06-13 16:00:00-05',
            TIMESTAMPTZ '2026-06-13 16:30:00-05'
        ),

        (
            'Suspicious login notification',
            'User received an unexpected login notification from an unfamiliar location.',
            'Closed',
            'High',
            'Security',
            'Suspicious Account Activity',
            'Security Information and Event Management',
            'mrobinson@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-06-15 07:50:00-05',
            TIMESTAMPTZ '2026-06-15 12:00:00-05',
            TIMESTAMPTZ '2026-06-15 11:45:00-05',
            TIMESTAMPTZ '2026-06-15 12:00:00-05'
        ),

        (
            'Possible malware activity detected',
            'Security monitoring identified unusual endpoint-related network activity.',
            'Resolved',
            'Critical',
            'Security',
            'Security Incident',
            'Intrusion Prevention Service',
            'levans@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-06-16 14:00:00-05',
            TIMESTAMPTZ '2026-06-16 19:30:00-05',
            TIMESTAMPTZ '2026-06-16 19:30:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Phishing message reported',
            'User received a suspicious message containing a credential harvesting link.',
            'Closed',
            'Critical',
            'Security',
            'Suspected Phishing',
            'Email Security Service',
            'eclark@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-06-18 09:15:00-05',
            TIMESTAMPTZ '2026-06-18 11:00:00-05',
            TIMESTAMPTZ '2026-06-18 10:45:00-05',
            TIMESTAMPTZ '2026-06-18 11:00:00-05'
        ),

        (
            'Office area has no cooling',
            'Several workspaces are reporting no cooling from the HVAC system.',
            'Closed',
            'High',
            'Facilities',
            'HVAC Issue',
            'HVAC Management System',
            'ifoster@acme.com',
            'rbrooks@acme.com',
            'Facilities Management',
            TIMESTAMPTZ '2026-06-19 08:00:00-05',
            TIMESTAMPTZ '2026-06-20 15:00:00-05',
            TIMESTAMPTZ '2026-06-20 14:30:00-05',
            TIMESTAMPTZ '2026-06-20 15:00:00-05'
        ),

        (
            'Electrical outlet not working',
            'Several electrical outlets in a shared workspace have stopped functioning.',
            'Resolved',
            'Medium',
            'Facilities',
            'Electrical Issue',
            'HVAC Management System',
            'gkim@acme.com',
            'rbrooks@acme.com',
            'Facilities Management',
            TIMESTAMPTZ '2026-06-22 10:30:00-05',
            TIMESTAMPTZ '2026-06-23 13:00:00-05',
            TIMESTAMPTZ '2026-06-23 13:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Repair requested for meeting area',
            'Door hardware in a meeting area requires repair.',
            'Closed',
            'Low',
            'Facilities',
            'Facilities Repair Request',
            'HVAC Management System',
            'othompson@acme.com',
            'rbrooks@acme.com',
            'Facilities Management',
            TIMESTAMPTZ '2026-06-24 09:00:00-05',
            TIMESTAMPTZ '2026-06-29 14:00:00-05',
            TIMESTAMPTZ '2026-06-29 13:30:00-05',
            TIMESTAMPTZ '2026-06-29 14:00:00-05'
        ),

        (
            'Need information about backup retention',
            'User requests clarification on enterprise backup retention periods.',
            'Resolved',
            'Low',
            'General Service Request',
            'Information Request',
            'Enterprise Backup Service',
            'dwilson@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-07-01 10:00:00-05',
            TIMESTAMPTZ '2026-07-01 15:30:00-05',
            TIMESTAMPTZ '2026-07-01 15:30:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Request new collaboration workspace',
            'Department needs a new shared collaboration workspace for a project.',
            'Closed',
            'Low',
            'General Service Request',
            'New Service Request',
            'Collaboration Platform',
            'mrobinson@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-02 13:15:00-05',
            TIMESTAMPTZ '2026-07-07 11:00:00-05',
            TIMESTAMPTZ '2026-07-07 10:45:00-05',
            TIMESTAMPTZ '2026-07-07 11:00:00-05'
        ),

        (
            'Need help using service portal',
            'User requests assistance locating an appropriate service request form.',
            'Resolved',
            'Low',
            'General Service Request',
            'General Assistance Request',
            'Enterprise Service Management Platform',
            'ifoster@acme.com',
            'jsmith@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-07-06 08:45:00-05',
            TIMESTAMPTZ '2026-07-06 10:15:00-05',
            TIMESTAMPTZ '2026-07-06 10:15:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Database cluster intermittently unavailable',
            'Business application connections to the production database are intermittently failing.',
            'Closed',
            'Critical',
            'Service Outages',
            'Intermittent Service Disruption',
            'Production Database Cluster',
            'aturner@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-08 06:30:00-05',
            TIMESTAMPTZ '2026-07-08 09:45:00-05',
            TIMESTAMPTZ '2026-07-08 09:30:00-05',
            TIMESTAMPTZ '2026-07-08 09:45:00-05'
        ),

        (
            'VPN access requested',
            'User needs remote access for an upcoming business trip.',
            'Closed',
            'Medium',
            'Access Management',
            'Permission Change',
            'Remote Access VPN',
            'smartinez@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-07-09 09:00:00-05',
            TIMESTAMPTZ '2026-07-10 16:30:00-05',
            TIMESTAMPTZ '2026-07-10 16:00:00-05',
            TIMESTAMPTZ '2026-07-10 16:30:00-05'
        ),

        (
            'Monitoring platform stopped reporting',
            'Several infrastructure systems are no longer reporting telemetry.',
            'Resolved',
            'High',
            'Business Applications',
            'Application Error',
            'Infrastructure Monitoring Platform',
            'knguyen@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-13 07:00:00-05',
            TIMESTAMPTZ '2026-07-14 12:30:00-05',
            TIMESTAMPTZ '2026-07-14 12:30:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'Backup jobs failing',
            'Nightly backup jobs have failed for two consecutive days.',
            'On Hold',
            'High',
            'Business Applications',
            'Application Error',
            'Enterprise Backup Service',
            'levans@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-15 08:00:00-05',
            TIMESTAMPTZ '2026-07-17 10:00:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Core network packet loss',
            'Multiple business systems are reporting elevated packet loss.',
            'Closed',
            'Critical',
            'Network and Connectivity',
            'Network Connectivity Issue',
            'Core Network',
            'cbennett@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-07-17 10:15:00-05',
            TIMESTAMPTZ '2026-07-17 15:00:00-05',
            TIMESTAMPTZ '2026-07-17 14:45:00-05',
            TIMESTAMPTZ '2026-07-17 15:00:00-05'
        ),

        (
            'Email delivery delayed',
            'Users report delayed delivery of internal and external email.',
            'Resolved',
            'High',
            'Service Outages',
            'Service Degradation',
            'Corporate Email Service',
            'ppatel@acme.com',
            'jsmith@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-07-24 08:30:00-05',
            TIMESTAMPTZ '2026-07-24 17:00:00-05',
            TIMESTAMPTZ '2026-07-24 17:00:00-05',
            NULL::TIMESTAMPTZ
        ),

        (
            'HR system access issue',
            'User receives an authorization error when opening employee records.',
            'Closed',
            'Medium',
            'Business Applications',
            'Application Access Request',
            'Human Resources Management System',
            'dwilson@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-07-27 09:30:00-05',
            TIMESTAMPTZ '2026-07-28 12:00:00-05',
            TIMESTAMPTZ '2026-07-28 11:30:00-05',
            TIMESTAMPTZ '2026-07-28 12:00:00-05'
        ),

        (
            'SIEM alert investigation requested',
            'Security team requests investigation of a high-confidence authentication alert.',
            'In Progress',
            'Critical',
            'Security',
            'Security Incident',
            'Security Information and Event Management',
            'gkim@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-08-04 08:00:00-05',
            TIMESTAMPTZ '2026-08-09 09:00:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Firewall policy review',
            'User requests review of network access required for a new service integration.',
            'Acknowledged',
            'Medium',
            'Access Management',
            'Permission Change',
            'Perimeter Firewall Service',
            'ifoster@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-08-05 13:00:00-05',
            TIMESTAMPTZ '2026-08-08 08:30:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'New HR system configuration request',
            'HR requests an update to a workflow configuration.',
            'Submitted',
            'Low',
            'Business Applications',
            'Application Configuration Request',
            'Human Resources Management System',
            'ppatel@acme.com',
            NULL,
            NULL,
            TIMESTAMPTZ '2026-08-06 10:30:00-05',
            TIMESTAMPTZ '2026-08-06 10:30:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Remote access authentication error',
            'User can connect to VPN but authentication fails after credential submission.',
            'In Progress',
            'High',
            'Network and Connectivity',
            'Remote Access Issue',
            'Remote Access VPN',
            'eclark@acme.com',
            'dchen@acme.com',
            'Network Operations',
            TIMESTAMPTZ '2026-08-06 15:00:00-05',
            TIMESTAMPTZ '2026-08-09 11:30:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'New application access needed',
            'User requires access to the collaboration platform for a cross-functional project.',
            'Acknowledged',
            'Low',
            'Access Management',
            'Application Access Request',
            'Collaboration Platform',
            'mrobinson@acme.com',
            'egarcia@acme.com',
            'Business Applications Support',
            TIMESTAMPTZ '2026-08-07 08:45:00-05',
            TIMESTAMPTZ '2026-08-08 10:30:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'HVAC temperature fluctuation',
            'Office temperature fluctuates significantly throughout the afternoon.',
            'On Hold',
            'Medium',
            'Facilities',
            'HVAC Issue',
            'HVAC Management System',
            'smartinez@acme.com',
            'rbrooks@acme.com',
            'Facilities Management',
            TIMESTAMPTZ '2026-08-07 12:00:00-05',
            TIMESTAMPTZ '2026-08-09 08:00:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Request backup restoration',
            'User requests restoration of a project file deleted earlier this week.',
            'In Progress',
            'Medium',
            'General Service Request',
            'General Assistance Request',
            'Enterprise Backup Service',
            'nwalker@acme.com',
            'mlee@acme.com',
            'IT Support',
            TIMESTAMPTZ '2026-08-08 08:30:00-05',
            TIMESTAMPTZ '2026-08-09 12:00:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Possible account compromise',
            'User reports unexpected password reset notifications and unfamiliar login activity.',
            'In Progress',
            'Critical',
            'Security',
            'Suspicious Account Activity',
            'Identity and Access Management Service',
            'aturner@acme.com',
            'jdoe@acme.com',
            'Cybersecurity',
            TIMESTAMPTZ '2026-08-08 16:00:00-05',
            TIMESTAMPTZ '2026-08-09 13:00:00-05',
            NULL::TIMESTAMPTZ,
            NULL::TIMESTAMPTZ
        ),

        (
            'Need service portal guidance',
            'User is unsure which request category should be used for a business application request.',
            'Submitted',
            'Low',
            'General Service Request',
            'Information Request',
            'Enterprise Service Management Platform',
            'levans@acme.com',
            NULL,
            NULL,
            TIMESTAMPTZ '2026-08-09 08:00:00-05',
            TIMESTAMPTZ '2026-08-09 08:00:00-05',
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