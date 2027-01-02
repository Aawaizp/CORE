BEGIN;

DO $$
DECLARE
    org BIGINT;
    job BIGINT;
    skill BIGINT;
    emp BIGINT;
    i INT;
BEGIN
    INSERT INTO organizations (name)
    VALUES ('Skill Gap Test') RETURNING id INTO org;

    INSERT INTO job_roles (organization_id, title)
    VALUES (org, 'Analyst') RETURNING id INTO job;

    INSERT INTO skills (name, category)
    VALUES ('Test SQL', 'Technical') RETURNING id INTO skill;

    INSERT INTO role_skills
        (organization_id, job_role_id, skill_id,
         required_proficiency, importance)
    VALUES (org, job, skill, 3, 'required');

    FOR i IN 1..5 LOOP
        INSERT INTO employees
            (organization_id, employee_code, full_name)
        VALUES (org, 'TEST-' || i, 'Test Employee ' || i)
        RETURNING id INTO emp;

        INSERT INTO employee_roles
            (organization_id, employee_id, job_role_id)
        VALUES (org, emp, job);

        IF i < 3 THEN
            INSERT INTO employee_skills
                (organization_id, employee_id, skill_id,
                 proficiency_level, evidence_source,
                 verification_status)
            VALUES (
                org, emp, skill,
                CASE WHEN i = 1 THEN 2 ELSE 4 END,
                'assessment', 'verified'
            );
        END IF;

        IF i IN (4, 5) THEN
    INSERT INTO employee_skills
        (organization_id, employee_id, skill_id,
         proficiency_level, evidence_source, verification_status)
    VALUES (
        org, emp, skill, 5, 'assessment',
        CASE WHEN i = 4 THEN 'pending' ELSE 'rejected' END
    );
END IF;
    END LOOP;

    PERFORM set_config('app.organization_id', org::text, true);
END $$;

SET LOCAL ROLE core_app;

DO $$
DECLARE
    matched INT;
BEGIN
    SELECT count(*) INTO matched
    FROM employees e
    JOIN employee_roles er
        ON er.organization_id = e.organization_id
        AND er.employee_id = e.id
    JOIN role_skills rs
        ON rs.organization_id = er.organization_id
        AND rs.job_role_id = er.job_role_id
    LEFT JOIN employee_skills es
        ON es.organization_id = e.organization_id
        AND es.employee_id = e.id
        AND es.skill_id = rs.skill_id
        AND es.verification_status = 'verified'
    JOIN (
        VALUES
            ('TEST-1', 'below_target'),
            ('TEST-2', 'meets_target'),
            ('TEST-3', 'no_verified_evidence'),
            ('TEST-4', 'no_verified_evidence'),
            ('TEST-5', 'no_verified_evidence')
    ) AS expected(employee_code, gap_status)
        ON expected.employee_code = e.employee_code
    WHERE CASE
        WHEN es.skill_id IS NULL THEN 'no_verified_evidence'
        WHEN es.proficiency_level < rs.required_proficiency
            THEN 'below_target'
        ELSE 'meets_target'
    END = expected.gap_status;

    IF matched <> 5 THEN
        RAISE EXCEPTION 'FAIL: expected 5 matching cases, got %', matched;
    END IF;

    RAISE NOTICE 'PASS: all five gap classifications matched';
END $$;