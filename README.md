# Enterprise Service Management SQL Analytics

## Overview

This project is a PostgreSQL-based analytics database designed to simulate enterprise service management operations.

The database models service tickets, users, support teams, configuration items, issue classifications, priorities, and ticket statuses. It is intended to support operational reporting and SQL-based analysis of service delivery performance.

The project is designed as a hands-on SQL learning exercise focused on relational database design, data integrity, analytical querying, and reporting.

## Objectives

This project will demonstrate the ability to:

- Design a normalized relational database schema
- Define primary keys, foreign keys, and data constraints
- Model one-to-many and many-to-many relationships
- Insert and validate structured operational data
- Query data using joins, filtering, grouping, and aggregation
- Use common table expressions and subqueries
- Perform analysis with SQL window functions
- Calculate operational metrics such as ticket volume, resolution time, SLA performance, and backlog
- Create reusable reporting views
- Document database assumptions and design decisions

## Business Scenario

The simulated organization uses a centralized enterprise service management platform to support multiple internal business functions.

Employees submit tickets representing incidents and service requests. Tickets are classified by issue category and issue type, associated with configuration items, prioritized according to operational urgency, and assigned to service teams and individual agents.

Management requires SQL-based reporting to evaluate workload, service performance, backlog, recurring issues, and resolution trends.

Example analytical questions include:

- How many tickets are created over time?
- Which teams receive the highest ticket volume?
- Which issue categories produce the largest backlog?
- What is the average resolution time by team or issue type?
- What percentage of tickets meet their resolution targets?
- Which configuration item types generate the most service activity?
- How is workload distributed among service agents?
- Are resolution times improving or worsening over time?

## Data Model

The initial schema includes the following entities:

- `users`
- `teams`
- `team_memberships`
- `configuration_items`
- `issue_categories`
- `issue_types`
- `priorities`
- `ticket_statuses`
- `tickets`

The model intentionally favors a manageable analytics-focused design rather than attempting to reproduce a complete enterprise service management platform.

Configuration items, issue categories, and issue types are stored independently on tickets rather than being governed by a complete service catalog or service offering model.

## Project Structure

```text
esm-sql-analytics/
├── README.md
└── sql/
    ├── 01_schema.sql
    ├── 02_seed_data.sql
    ├── 03_analysis.sql
    └── 04_views.sql
```

## SQL Files

### `01_schema.sql`

Defines tables, primary keys, foreign keys, constraints, and relationships.

### `02_seed_data.sql`

Contains sample data used to populate the database for analysis.

### `03_analysis.sql`

Contains analytical SQL queries used to evaluate service management activity and performance.

### `04_views.sql`

Contains reusable database views intended to support reporting and operational analysis.

## Technology

- PostgreSQL
- SQL
- Visual Studio Code
- Git
- GitHub

## Planned Analysis

The project will include analysis of:

- Ticket volume
- Ticket backlog
- Resolution time
- SLA compliance
- Team workload
- Agent workload
- Issue frequency
- Configuration item activity
- Priority distribution
- Service performance trends

## Design Notes

The database is intentionally scoped as a learning and analytics project.

Several areas could be normalized or expanded in future iterations, including:

- Departments
- Service catalog structures
- Service offerings
- SLA policies
- Configuration item ownership
- Default support routing
- Ticket assignment history
- Status history
- Business-hour-aware SLA calculations

These areas may be explored in future mini projects as the data model becomes more sophisticated.

## Status

Project in development.
