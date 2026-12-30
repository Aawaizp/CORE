BEGIN;

DO $$
DECLARE
    org_a BIGINT;
    org_b BIGINT;
    user_b BIGINT;
BEGIN
    INSERT INTO organizations (name)
    VALUES ('Test Company A') RETURNING id INTO org_a;

    INSERT INTO organizations (name)
    VALUES ('Test Company B') RETURNING id INTO org_b;

    INSERT INTO users (email, password_hash)
    VALUES ('tenant-test@example.invalid', 'test-only')
    RETURNING id INTO user_b;

    INSERT INTO organization_members (organization_id, user_id, role)
    VALUES (org_b, user_b, 'employee');

    BEGIN
        INSERT INTO employees (
            organization_id, employee_code, full_name, user_id
        )
        VALUES (org_a, 'TEST-001', 'Test Employee', user_b);

        RAISE EXCEPTION 'FAIL: cross-company link was accepted';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'PASS: cross-company link was rejected';
    END;
END;
$$;

ROLLBACK;