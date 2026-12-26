-- Supplemental read-only verification examples for PostgreSQL.
-- These queries are provided for reproducibility; not new lab results.

SELECT member_role.rolname AS login_role,
       group_role.rolname AS granted_role
FROM pg_auth_members AS membership
JOIN pg_roles AS member_role ON membership.member = member_role.oid
JOIN pg_roles AS group_role ON membership.roleid = group_role.oid
WHERE member_role.rolname IN ('portfolio_viewer', 'portfolio_editor')
ORDER BY login_role, granted_role;

-- Lists accessible trigger metadata; inspect your own sandbox schema.
SELECT event_object_schema,
       event_object_table,
       trigger_name,
       event_manipulation,
       action_timing
FROM information_schema.triggers
WHERE event_object_schema NOT IN ('pg_catalog', 'information_schema')
ORDER BY event_object_schema, event_object_table, trigger_name;
