BEGIN;

DO $$
DECLARE
    org_a BIGINT;
    org_b BIGINT;
BEGIN
    INSERT INTO organizations (name)
    VALUES ('Insert Test A') RETURNING id INTO org_a;

    INSERT INTO organizations (name)
    VALUES ('Insert Test B') RETURNING id INTO org_b;

    PERFORM set_config('app.organization_id', org_a::text, true);
    PERFORM set_config('core_test.org_b', org_b::text, true);
END;
$$;

SET LOCAL ROLE core_app;

DO $$
BEGIN
    BEGIN
        INSERT INTO employees (organization_id, employee_code, full_name)
        VALUES (
            current_setting('core_test.org_b')::BIGINT,
            'RLS-INSERT',
            'Test Employee'
        );

        RAISE EXCEPTION 'FAIL: cross-company insert was accepted';
    EXCEPTION
        WHEN insufficient_privilege THEN
            RAISE NOTICE 'PASS: cross-company insert was rejected';
    END;
END;
$$;

ROLLBACK;