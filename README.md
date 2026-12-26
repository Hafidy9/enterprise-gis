# Enterprise GIS & Spatial Database Management

University of Washington — GEOG 482, Lab 5 | December 2026

[View the project summary (PDF)](Enterprise_GIS_Portfolio_Hafid_Yassin.pdf) · [Full GIS portfolio](https://hafidy9.github.io)

## Project overview

This lab explored how a shared spatial database can support a hypothetical county parks department. I worked with an Azure-hosted PostgreSQL database and connected to it using QGIS. The goal was to understand role-based access, controlled editing, and automatic updates to geographic records.

## Tools and techniques

- QGIS desktop GIS client
- Azure Database for PostgreSQL and PostGIS spatial data
- PostgreSQL roles and SQL grants
- Spatial data management, editing permissions, and triggers
- Audit fields for tracking edits

## Workflow

1. Connect to the spatial database from QGIS.
2. Create separate login accounts for a read-only user and an editor.
3. Assign group roles using SQL grants.
4. Test editing and viewing permissions from each account.
5. Add a proposed park and review the automated calculations.
6. Edit an existing park and verify audit-field updates.

## Results observed in the lab

| Test | Observation |
| --- | --- |
| Read-only account | Parks could be viewed, but editing and saving were disabled in QGIS. |
| Editor account | An existing park could be edited. |
| Park insertion | The trigger calculated area and nearest-service values; the census tract field returned NULL. |
| Audit tracking | Editing a park updated its `date_modified` and `modified_by` fields. |

## Repository contents

- `role_setup.sql` — the role-creation and grant statements from the original lab, with account names replaced by generic example names. The existing group roles must already be configured in the database.
- `verify_roles.sql` — supplementary, read-only SQL queries to verify role membership and inspect available triggers. These are reference examples, not additional results claimed from the original lab.
- `Enterprise_GIS_Portfolio_Hafid_Yassin.pdf` — project summary and conceptual architecture.

## Reproducing the workflow

Use a **sandbox database** where you have administrative permission. The lab's existing group roles, spatial layers, and trigger functions are not included; this is a portfolio excerpt, not a complete deployment. Review the SQL before running it. If the existing group roles have not been configured, the grants will fail. Set authentication separately using your approved database administration workflow.

No passwords, database connection strings, actual server identifiers, or raw restricted dataset are included.

## What I learned

A shared database supports consistent data access, but permissions should be tested from real user roles. Triggers can automate important updates while audit fields help track edits. The NULL census tract value shows why spatial outputs should be checked rather than assumed to be complete.

*Academic coursework, not a production deployment or a project commissioned by King County.*
