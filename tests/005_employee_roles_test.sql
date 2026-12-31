BEGIN;

DO $$
DECLARE
    org_a BIGINT;
    org_b BIGINT;
    employee_a BIGINT;
    role_a BIGINT;
    role_b BIGINT;
BEGIN
    INSERT INTO organizations (name) VALUES ('Role Test A')
        RETURNING id INTO org_a;
    INSERT INTO organizations (name) VALUES ('Role Test B')
        RETURNING id INTO org_b;

    INSERT INTO employees (organization_id, employee_code, full_name)
        VALUES (org_a, 'TEST-A', 'Test Employee')
        RETURNING id INTO employee_a;

    INSERT INTO job_roles (organization_id, title)
        VALUES (org_a, 'Analyst')
        RETURNING id INTO role_a;
    INSERT INTO job_roles (organization_id, title)
        VALUES (org_b, 'Analyst')
        RETURNING id INTO role_b;

    PERFORM set_config('app.organization_id', org_a::text, true);
    PERFORM set_config('core_test.employee_a', employee_a::text, true);
    PERFORM set_config('core_test.role_a', role_a::text, true);
    PERFORM set_config('core_test.role_b', role_b::text, true);
END $$;

SET LOCAL ROLE core_app;

DO $$
BEGIN
    INSERT INTO employee_roles (organization_id, employee_id, job_role_id)
    VALUES (
        current_setting('app.organization_id')::bigint,
        current_setting('core_test.employee_a')::bigint,
        current_setting('core_test.role_a')::bigint
    );
    RAISE NOTICE 'PASS: same-company role assignment accepted';

    BEGIN
        INSERT INTO employee_roles (organization_id, employee_id, job_role_id)
        VALUES (
            current_setting('app.organization_id')::bigint,
            current_setting('core_test.employee_a')::bigint,
            current_setting('core_test.role_b')::bigint
        );
        RAISE EXCEPTION 'FAIL: cross-company role assignment was allowed';
    EXCEPTION WHEN foreign_key_violation THEN
        RAISE NOTICE 'PASS: cross-company role assignment rejected';
    END;
END $$;

ROLLBACK;