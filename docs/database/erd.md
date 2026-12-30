
# CORE — Database Design

## Initial tables

- organizations: id, name
- users: id, email, password_hash
- organization_members: organization_id, user_id, role
- employees: id, organization_id, employee_code, full_name, user_id

## Relationships

- An organization has many employees.
- An organization has many members.
- A user can belong to multiple organizations.
- An employee may have a user account.

## Constraints

- User emails are unique.
- Each user has at most one membership per organization.
- Employee codes are unique within an organization.
- An employee's linked user must be a member of the same organization.
- An employee may have no linked user account.
