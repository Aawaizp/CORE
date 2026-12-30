BEGIN;

-- Create two companies and one employee per company.
INSERT INTO organizations (name) VALUES ('RLS Test A'), ('RLS Test B');

INSERT INTO employees (organization_id, employee_code, full_name)
SELECT id, 'RLS-001', 'Test Employee'
FROM organizations
WHERE name IN ('RLS Test A', 'RLS Test B');

-- Set the active company before switching to the app role.
SELECT set_config('app.organization_id', id::text, true)
FROM organizations
WHERE name = 'RLS Test A';

SET LOCAL ROLE core_app;

DO $$
DECLARE
    visible_count INTEGER;
    changed_count INTEGER;
BEGIN
    SELECT count(*) INTO visible_count
    FROM employees
    WHERE employee_code = 'RLS-001';

    IF visible_count <> 1 THEN
        RAISE EXCEPTION 'FAIL: expected 1 visible employee, got %',
            visible_count;
    END IF;

    UPDATE employees
    SET full_name = 'Changed'
    WHERE employee_code = 'RLS-001';

    GET DIAGNOSTICS changed_count = ROW_COUNT;

    IF changed_count <> 1 THEN
        RAISE EXCEPTION 'FAIL: expected 1 updated employee, got %',
            changed_count;
    END IF;

    RAISE NOTICE 'PASS: only the active company employee was visible and updated';
END;
$$;

ROLLBACK;