# Enterprise Service Management SQL Analytics

## Overview

This project is a PostgreSQL-based analytics database designed to simulate enterprise service management operations.

The database models service tickets, users, support teams, configuration items, issue classifications, priorities, ticket statuses, and service-level targets. It supports SQL-based analysis of ticket volume, backlog, resolution performance, assignment patterns, and SLA compliance.

The project was built as a hands-on SQL learning exercise focused on relational database design, data integrity, analytical querying, reusable views, and operational reporting.

## Objectives

This project demonstrates the ability to:

- Design a normalized relational database schema
- Define primary keys, foreign keys, composite keys, and constraints
- Model one-to-many and many-to-many relationships
- Use PostgreSQL identity columns and UUID primary keys
- Enforce data quality with `CHECK`, `NOT NULL`, and `UNIQUE` constraints
- Use triggers to maintain modification timestamps
- Seed relational data while resolving foreign keys through lookup values
- Query data using joins, filtering, grouping, and aggregation
- Use `CASE` expressions for conditional analysis
- Perform date and interval arithmetic
- Use Common Table Expressions (CTEs)
- Use SQL window functions such as `ROW_NUMBER()`, `AVG() OVER()`, and `LAG()`
- Calculate SLA compliance and ticket resolution metrics
- Analyze active backlog and ticket aging
- Create reusable database views
- Document schema assumptions and future expansion opportunities

## Business Scenario

The simulated organization uses a centralized enterprise service management platform to support multiple internal business functions.

Employees submit tickets representing incidents and service requests. Tickets are classified by issue category and issue type, associated with configuration items, prioritized according to operational urgency, and assigned to support teams and individual agents.

The dataset supports operational questions such as:

- How many tickets exist in each status?
- Which priorities receive the most tickets?
- Which teams receive the highest ticket volume?
- Which issue categories generate the most work?
- Which configuration item types generate the most tickets?
- What is the average resolution time by team?
- Which tickets met or missed their resolution SLA?
- What percentage of resolved tickets met SLA?
- How does SLA compliance vary by priority?
- Which resolved tickets took the longest within each priority?
- How does an individual ticket compare with the average resolution time for its priority?
- How has ticket volume changed by month?
- Which unresolved tickets have been open the longest?

## Data Model

The schema includes the following tables:

- `users`
- `teams`
- `team_memberships`
- `configuration_items`
- `issue_categories`
- `issue_types`
- `ticket_priorities`
- `ticket_statuses`
- `tickets`

### Key Relationships

- One user can request many tickets
- One user can be assigned many tickets as an agent
- Users and teams have a many-to-many relationship through `team_memberships`
- One team can be assigned many tickets
- One configuration item can be associated with many tickets
- One issue category can be associated with many tickets
- One issue type can be associated with many tickets
- One ticket priority can be associated with many tickets
- One ticket status can be associated with many tickets

## Schema Design

### Users

Users may represent requestors, service agents, or administrators.

Platform roles are constrained to:

- `Admin`
- `Agent`
- `User`

User IDs use UUIDs generated with `gen_random_uuid()`.

Email uniqueness is enforced case-insensitively through a unique index on `LOWER(email_address)`.

### Teams

Teams represent operational support groups such as:

- IT Support
- Network Operations
- Cybersecurity
- Facilities Management
- Business Applications Support

### Team Memberships

`team_memberships` implements the many-to-many relationship between users and teams.

The composite primary key is:

```sql
PRIMARY KEY (team_id, user_id)
```

This prevents duplicate membership records.

### Configuration Items

Configuration items represent managed services, systems, applications, platforms, and operational components.

Examples include:

- Corporate Email Service
- Production Database Cluster
- Core Network
- Remote Access VPN
- Identity and Access Management Service
- Finance Management System
- HVAC Management System

Configuration item status is constrained to:

- `Active`
- `Inactive`
- `Maintenance`
- `Retired`

The current model intentionally focuses on configuration management rather than asset inventory. Physical asset management may be separated into its own data model in a future iteration.

### Ticket Priorities

Ticket priorities define both response and resolution targets using PostgreSQL `INTERVAL` values.

Priorities include:

- Low
- Medium
- High
- Critical

The schema enforces:

- Response targets must be greater than zero
- Resolution targets must be greater than zero
- Response targets cannot exceed resolution targets

### Ticket Statuses

Ticket statuses include:

- Submitted
- Acknowledged
- In Progress
- Resolved
- Closed
- On Hold
- Cancelled

The `is_closed_status` flag allows backlog queries to identify active tickets without hard-coding individual status names.

### Tickets

Tickets contain foreign keys linking operational activity to:

- Status
- Priority
- Issue category
- Issue type
- Configuration item
- Requestor
- Assigned agent
- Assigned team

Ticket lifecycle timestamps include:

- `created_at`
- `modified_at`
- `resolved_at`
- `closed_at`

Database constraints prevent invalid timestamp sequences.

A PostgreSQL trigger automatically updates `modified_at` whenever a ticket record is updated.

## Seed Dataset

The project includes a synthetic enterprise service management dataset containing:

- 7 ticket statuses
- 4 priority levels
- 10 issue categories
- 30 issue types
- 5 support teams
- 20 configuration items
- 20 users
- 8 team memberships
- 50 tickets

The synthetic tickets include deliberate variation across:

- Priority
- Status
- Support team
- Assigned agent
- Configuration item
- Issue category
- Issue type
- SLA performance
- Resolution duration
- Ticket age
- Assignment state

The dataset includes both SLA successes and SLA breaches, active backlog, closed work, unassigned tickets, and recurring operational issues.

## Project Structure

```text
esm-sql-analytics/
├── README.md
└── sql/
    ├── 01_schema.sql
    ├── 02_seed_data.sql
    ├── 02b_additional_tickets.sql
    ├── 03_analysis.sql
    └── 04_views.sql
```

## SQL Files

### `01_schema.sql`

Defines:

- Tables
- Primary keys
- Foreign keys
- Composite keys
- Constraints
- Case-insensitive email uniqueness
- Ticket modification trigger

### `02_seed_data.sql`

Populates the initial lookup data, users, team memberships, and starter ticket dataset.

### `02b_additional_tickets.sql`

Adds additional synthetic ticket records to expand the analytical dataset to 50 tickets.

This file is maintained separately during development to allow incremental data generation.

### `03_analysis.sql`

Contains analytical SQL queries covering:

- Ticket distribution by status
- Ticket distribution by priority
- Ticket volume by support team
- Ticket volume by issue category
- Ticket volume by configuration item type
- Average resolution time
- SLA result calculation
- SLA compliance percentage
- SLA compliance by priority
- CTE-based SLA analysis
- Window function ranking
- Windowed averages
- Comparison against priority-level averages
- `LAG()` analysis
- Monthly ticket volume trends
- Active backlog aging

### `04_views.sql`

Defines reusable views for reporting and downstream analysis.

#### `vw_ticket_details`

Provides a flattened, human-readable ticket dataset with descriptive values for:

- Status
- Priority
- Category
- Issue type
- Configuration item
- Requestor
- Assigned agent
- Assigned team

#### `vw_resolved_ticket_sla`

Provides resolved ticket SLA details including:

- Priority
- Actual resolution time
- Target resolution time
- SLA result

#### `vw_active_backlog`

Provides current unresolved ticket information including:

- Priority
- Status
- Assigned team
- Ticket age

Ticket age is calculated dynamically using `NOW()`.

## Example Analysis

### Ticket Volume by Status

```sql
SELECT
    ts.ticket_status_name,
    COUNT(t.ticket_id) AS ticket_count
FROM tickets t
JOIN ticket_statuses ts
    ON t.ticket_status_id = ts.ticket_status_id
GROUP BY ts.ticket_status_name
ORDER BY ticket_count DESC;
```

### SLA Compliance by Priority

```sql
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
```

### Ranking Resolution Time Within Priority

```sql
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
```

## Running the Project

### Requirements

- PostgreSQL 17 or later
- `psql`
- Git
- Visual Studio Code or another SQL editor

### 1. Create the Database

```sql
CREATE DATABASE esm_sql_analytics;
```

### 2. Create the Schema

From the repository root:

```powershell
psql -U postgres -d esm_sql_analytics -f .\sql\01_schema.sql
```

### 3. Load Seed Data

```powershell
psql -U postgres -d esm_sql_analytics -f .\sql\02_seed_data.sql
```

Then load the expanded ticket dataset:

```powershell
psql -U postgres -d esm_sql_analytics -f .\sql\02b_additional_tickets.sql
```

### 4. Run Analytical Queries

```powershell
psql -U postgres -d esm_sql_analytics -f .\sql\03_analysis.sql
```

### 5. Create Reporting Views

```powershell
psql -U postgres -d esm_sql_analytics -f .\sql\04_views.sql
```

### 6. Verify the Dataset

```sql
SELECT COUNT(*) FROM tickets;
```

Expected result:

```text
50
```

## Technologies and SQL Concepts

- PostgreSQL
- SQL
- Visual Studio Code
- Git
- GitHub
- UUIDs
- Identity columns
- Primary keys
- Foreign keys
- Composite keys
- Constraints
- Indexes
- Triggers
- Inner joins
- Left joins
- Aggregation
- Conditional aggregation
- `CASE`
- `COALESCE`
- `DATE_TRUNC`
- Interval arithmetic
- Common Table Expressions
- Window functions
- `ROW_NUMBER`
- `LAG`
- Reusable views

## Design Decisions

The project intentionally favors a manageable analytics-focused model rather than attempting to reproduce a complete enterprise service management platform.

Several design choices were deliberately simplified.

### Issue Classification

Issue categories and issue types are stored independently on tickets.

A more mature service catalog could define valid category, issue type, configuration item, and routing combinations through service offerings or junction tables.

### SLA Management

Response and resolution targets are currently stored directly on ticket priorities.

A future design could normalize these values into standalone SLA policies supporting:

- Different targets by service
- Business hours
- Customer tiers
- Contract-specific targets
- Escalation policies

### Departments

Department is currently stored directly on user records.

A future iteration could normalize departments into their own table.

### Asset Management

The current project models configuration items but does not maintain a standalone asset inventory.

A future project could distinguish assets from configuration items and model relationships between them.

### Assignment History

Tickets currently record only the current assigned agent and team.

A more mature implementation could add:

- Assignment history
- Status history
- Reassignment metrics
- Queue duration
- Agent touch time

### Cross-Table Business Rules

Some rules are documented but not enforced directly by the current schema.

For example:

- Only Admin or Agent users should belong to support teams
- Only Admin or Agent users should be assigned as ticket agents

These rules require cross-table validation and could be implemented with PostgreSQL triggers in a future iteration.

## Future Enhancements

Potential follow-up projects include:

- Asset management schema
- Service catalog and service offerings
- Standalone SLA policies
- Business-hour-aware SLA calculations
- Ticket assignment history
- Ticket status history
- Department normalization
- Advanced PostgreSQL triggers
- Stored procedures
- Materialized views
- Query performance analysis and indexing
- BI dashboard integration
- Larger synthetic datasets

## Status

Core project complete.

The database currently includes a reproducible schema, synthetic ESM dataset, analytical SQL queries, SLA reporting, window function analysis, and reusable reporting views.
