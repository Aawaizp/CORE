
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

## Entity relationship diagram

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ ORGANIZATION_MEMBERS : has
    USERS ||--o{ ORGANIZATION_MEMBERS : joins
    ORGANIZATIONS ||--o{ EMPLOYEES : employs
    ORGANIZATION_MEMBERS |o--o| EMPLOYEES : links_to
```

## PostgreSQL key rules

- organizations: PRIMARY KEY (id)
- users: PRIMARY KEY (id), UNIQUE (email)
- organization_members: PRIMARY KEY (organization_id, user_id)
- employees: PRIMARY KEY (id)
- employees: UNIQUE (organization_id, employee_code)
- employees: UNIQUE (organization_id, user_id)

### Foreign keys

- organization_members.organization_id → organizations.id
- organization_members.user_id → users.id
- employees.organization_id → organizations.id
- employees.(organization_id, user_id)
  → organization_members.(organization_id, user_id)

### Optional account link

employees.user_id can be NULL until the employee gets an account.

The composite foreign key prevents an employee from linking to
a user who belongs only to another organization.