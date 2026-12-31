BEGIN;

CREATE ROLE core_app NOLOGIN;

GRANT USAGE ON SCHEMA public TO core_app;
GRANT SELECT, INSERT, UPDATE, DELETE
    ON employees TO core_app;

ALTER TABLE employees ENABLE ROW LEVEL SECURITY;

CREATE POLICY employee_org_isolation
    ON employees
    FOR ALL
    TO core_app
    USING (
        organization_id =
        NULLIF(current_setting('app.organization_id', true), '')::BIGINT
    )
    WITH CHECK (
        organization_id =
        NULLIF(current_setting('app.organization_id', true), '')::BIGINT
    );

COMMIT;