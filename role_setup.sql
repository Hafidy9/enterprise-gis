-- GEOG 482 Lab 5: sanitized excerpt of role creation and grants.
-- Prerequisites: run as an authorized administrator in a sandbox database.
-- Group roles read_only and editor must already exist.
-- Account names are placeholders; no credentials are stored here.

BEGIN;
CREATE USER portfolio_viewer WITH LOGIN;
CREATE USER portfolio_editor WITH LOGIN;
GRANT read_only TO portfolio_viewer;
GRANT read_only TO portfolio_editor;
GRANT editor TO portfolio_editor;
COMMIT;

-- Set login passwords separately, through psql's interactive \password
-- command or the approved database administration interface.
-- Check memberships using verify_roles.sql.
