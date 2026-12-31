BEGIN;

-- Allow foreign keys to verify that an employee belongs to the company.
ALTER TABLE employees
    ADD CONSTRAINT employees_org_id_unique
    UNIQUE (organization_id, id);

CREATE TABLE skills (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    description TEXT
);

CREATE TABLE job_roles (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(id),
    title TEXT NOT NULL,
    description TEXT,
    UNIQUE (organization_id, title),
    UNIQUE (organization_id, id)
);

CREATE TABLE employee_skills (
    organization_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    skill_id BIGINT NOT NULL REFERENCES skills(id),
    proficiency_level SMALLINT NOT NULL
        CHECK (proficiency_level BETWEEN 1 AND 5),
    evidence_source TEXT NOT NULL,
    verification_status TEXT NOT NULL DEFAULT 'pending'
        CHECK (verification_status IN ('pending', 'verified', 'rejected')),
    PRIMARY KEY (employee_id, skill_id),
    FOREIGN KEY (organization_id, employee_id)
        REFERENCES employees (organization_id, id)
);

CREATE TABLE role_skills (
    organization_id BIGINT NOT NULL,
    job_role_id BIGINT NOT NULL,
    skill_id BIGINT NOT NULL REFERENCES skills(id),
    required_proficiency SMALLINT NOT NULL
        CHECK (required_proficiency BETWEEN 1 AND 5),
    importance TEXT NOT NULL
        CHECK (importance IN ('required', 'preferred')),
    PRIMARY KEY (job_role_id, skill_id),
    FOREIGN KEY (organization_id, job_role_id)
        REFERENCES job_roles (organization_id, id)
);

GRANT SELECT ON skills TO core_app;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON job_roles, employee_skills, role_skills TO core_app;

GRANT USAGE ON SEQUENCE job_roles_id_seq TO core_app;

ALTER TABLE job_roles ENABLE ROW LEVEL SECURITY;
ALTER TABLE employee_skills ENABLE ROW LEVEL SECURITY;
ALTER TABLE role_skills ENABLE ROW LEVEL SECURITY;

CREATE POLICY job_roles_org_isolation ON job_roles
    TO core_app
    USING (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT)
    WITH CHECK (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT);

CREATE POLICY employee_skills_org_isolation ON employee_skills
    TO core_app
    USING (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT)
    WITH CHECK (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT);

CREATE POLICY role_skills_org_isolation ON role_skills
    TO core_app
    USING (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT)
    WITH CHECK (organization_id = NULLIF(current_setting('app.organization_id', true), '')::BIGINT);

COMMIT;