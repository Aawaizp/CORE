BEGIN;

DO $$
DECLARE
    org_a BIGINT;
    org_b BIGINT;
    role_a BIGINT;
    role_b BIGINT;
    skill BIGINT;
BEGIN
    INSERT INTO organizations (name) VALUES ('Role Skills Test A')
        RETURNING id INTO org_a;
    INSERT INTO organizations (name) VALUES ('Role Skills Test B')
        RETURNING id INTO org_b;

    INSERT INTO job_roles (organization_id, title)
        VALUES (org_a, 'Analyst') RETURNING id INTO role_a;
    INSERT INTO job_roles (organization_id, title)
        VALUES (org_b, 'Analyst') RETURNING id INTO role_b;

    INSERT INTO skills (name, category)
        VALUES ('Role isolation test skill', 'Test')
        RETURNING id INTO skill;

    INSERT INTO role_skills
        (organization_id, job_role_id, skill_id,
         required_proficiency, importance)
    VALUES
        (org_a, role_a, skill, 3, 'required'),
        (org_b, role_b, skill, 4, 'preferred');

    PERFORM set_config('app.organization_id', org_a::text, true);
    PERFORM set_config('core_test.org_b', org_b::text, true);
    PERFORM set_config('core_test.role_b', role_b::text, true);
    PERFORM set_config('core_test.skill', skill::text, true);
END $$;

SET LOCAL ROLE core_app;

DO $$
BEGIN
    IF (SELECT count(*) FROM role_skills) <> 1 THEN
        RAISE EXCEPTION 'FAIL: expected exactly one visible requirement';
    END IF;

    RAISE NOTICE 'PASS: only the active company requirement is visible';

    BEGIN
        INSERT INTO role_skills
            (organization_id, job_role_id, skill_id,
             required_proficiency, importance)
        VALUES (
            current_setting('core_test.org_b')::bigint,
            current_setting('core_test.role_b')::bigint,
            current_setting('core_test.skill')::bigint,
            3, 'required'
        );
        RAISE EXCEPTION 'FAIL: cross-company insert was allowed';
    EXCEPTION WHEN insufficient_privilege THEN
        RAISE NOTICE 'PASS: cross-company insert was rejected';
    END;
END $$;

ROLLBACK;