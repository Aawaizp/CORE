
# CORE — Skills and Job Roles Data Model

## 1. job_roles

Stores job roles within an organization.

- id: Primary key
- organization_id: Organization reference
- title: Job title
- description: Role description

Unique: (organization_id, title)

## 2. skills

Stores the standardized skills catalogue.

- id: Primary key
- name: Skill name
- category: Technical, analytical, communication, etc.
- description: Skill description

Skill names should be standardized to avoid duplicates.

## 3. employee_skills

Connects employees with their skills.

- employee_id: Employee reference
- skill_id: Skill reference
- proficiency_level: 1–5
- evidence_source: Self-reported, assessment, certification, etc.
- verification_status: Pending, verified, rejected

Primary key: (employee_id, skill_id)

## 4. role_skills

Defines skills required for job roles.

- job_role_id: Job role reference
- skill_id: Skill reference
- required_proficiency: 1–5
- importance: Required or preferred

Primary key: (job_role_id, skill_id)

## Relationships

- One organization has many job roles.
- One employee can have many skills.
- One skill can belong to many employees.
- One job role requires many skills.
- One skill can be required by many job roles.

## Design principles

- Employee-reported skills are not automatically verified.
- Proficiency levels must have consistent definitions.
- Skills should have stable identifiers.
- Organization-owned records must respect tenant isolation.
- Skill requirements should be versionable as roles evolve.
