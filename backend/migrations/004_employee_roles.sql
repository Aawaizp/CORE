BEGIN;

CREATE TABLE employee_roles (
    organization_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    job_role_id BIGINT NOT NULL,
    PRIMARY KEY (employee_id, job_role_id),
    FOREIGN KEY (organization_id, employee_id)
        REFERENCES employees (organization_id, id),
    FOREIGN KEY (organization_id, job_role_id)
        REFERENCES job_roles (organization_id, id)
);

GRANT SELECT, INSERT, UPDATE, DELETE
    ON employee_roles TO core_app;

ALTER TABLE employee_roles ENABLE ROW LEVEL SECURITY;

CREATE POLICY employee_roles_org_isolation ON employee_roles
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