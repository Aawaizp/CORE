SELECT
    e.employee_code,
    e.full_name,
    r.title AS job_role,
    s.name AS skill,
    rs.importance,
    rs.required_proficiency,
    es.proficiency_level AS verified_proficiency,
    CASE
        WHEN es.skill_id IS NULL THEN 'no_verified_evidence'
        WHEN es.proficiency_level < rs.required_proficiency THEN 'below_target'
        ELSE 'meets_target'
    END AS gap_status
FROM employee_roles er
JOIN employees e
    ON e.organization_id = er.organization_id
    AND e.id = er.employee_id
JOIN job_roles r
    ON r.organization_id = er.organization_id
    AND r.id = er.job_role_id
JOIN role_skills rs
    ON rs.organization_id = r.organization_id
    AND rs.job_role_id = r.id
JOIN skills s
    ON s.id = rs.skill_id
LEFT JOIN employee_skills es
    ON es.organization_id = e.organization_id
    AND es.employee_id = e.id
    AND es.skill_id = s.id
    AND es.verification_status = 'verified'
WHERE er.organization_id =
    NULLIF(current_setting('app.organization_id', true), '')::BIGINT
ORDER BY e.employee_code, r.title, s.name;