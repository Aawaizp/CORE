BEGIN;

DO $$
DECLARE
    org_a BIGINT;
    org_b BIGINT;
    employee_b BIGINT;
    skill BIGINT;
BEGIN
    INSERT INTO organizations (name) VALUES ('Skills Test A')
        RETURNING id INTO org_a;
    INSERT INTO organizations (name) VALUES ('Skills Test B')
        RETURNING id INTO org_b;
    INSERT INTO employees (organization_id, employee_code, full_name)
        VALUES (org_b, 'TEST-B', 'Test Employee')
        RETURNING id INTO employee_b;
    INSERT INTO skills (name, category)
        VALUES ('Isolation test skill', 'Test')
        RETURNING id INTO skill;

    PERFORM set_config('app.organization_id', org_a::text, true);
    PERFORM set_config('core_test.org_b', org_b::text, true);
    PERFORM set_config('core_test.employee_b', employee_b::text, true);
    PERFORM set_config('core_test.skill', skill::text, true);
END $$;

SET LOCAL ROLE core_app;

DO $$
BEGIN
    BEGIN
        INSERT INTO employee_skills
            (organization_id, employee_id, skill_id,
             proficiency_level, evidence_source)
        VALUES (
            current_setting('core_test.org_b')::bigint,
            current_setting('core_test.employee_b')::bigint,
            current_setting('core_test.skill')::bigint,
            3, 'test'
        );
        RAISE EXCEPTION 'FAIL: cross-company insert was allowed';
    EXCEPTION WHEN insufficient_privilege THEN
        RAISE NOTICE 'PASS: cross-company skill insert was rejected';
    END;
END $$;

ROLLBACK;