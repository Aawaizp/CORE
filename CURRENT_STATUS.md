
# CORE — Current Project Status

**Project:** Career Optimization and Resource Evolution (CORE)

**Description:** AI-powered workforce intelligence and transformation platform.

**Repository:** https://github.com/Aawaizp/CORE

**Last updated:** 2 January 2027

**Current phase:** Database Foundation + Backend API Development

---

## 1. Project Objective

CORE helps organizations understand how automation affects individual work tasks and plan workforce transitions through:

- Task-level automation analysis.
- Employee skill-gap analysis.
- Future workforce demand forecasting.
- Workforce transition simulations.
- Training and redeployment recommendations.
- Reinforcement learning for training-budget allocation.
- GenAI/RAG assistant for business insights.

CORE supports evidence-based workforce decisions.
AI must never autonomously decide employee layoffs.

## 2. Completed Work

### Project Foundation
- [x] Created GitHub repository.
- [x] Established project folder structure.
- [x] Created PROJECT_BIBLE.md.
- [x] Created README.md.
- [x] Created architecture documentation.
- [x] Created database design documentation.

### Infrastructure
- [x] Installed Docker Desktop.
- [x] Configured PostgreSQL 17 using Docker Compose.
- [x] Created CORE database.
- [x] Verified PostgreSQL connectivity.

### Database Foundation
- [x] Organizations table.
- [x] Users table.
- [x] Organization membership table.
- [x] Employees table.
- [x] Employee-to-organization membership constraints.
- [x] Employee row-level security policy.
- [x] Shared skills catalogue.
- [x] Company-specific employee skills.
- [x] Company-specific job roles.
- [x] Role skill requirements.
- [x] Employee-to-job-role assignments.
- [x] Composite foreign keys preventing cross-company relationships.

### Database Testing
- [x] Employee cross-company relationship tests.
- [x] Employee RLS read/update tests.
- [x] Cross-company employee insert rejection.
- [x] Cross-company employee skill insert rejection.
- [x] Same-company role assignment test.
- [x] Cross-company role assignment rejection.
- [x] Skill-gap classification test.

### First Business Feature: Skill-Gap Analysis
- [x] Created backend/queries/skill_gaps.sql.
- [x] Compared required proficiency against verified proficiency.
- [x] Implemented below_target classification.
- [x] Implemented meets_target classification.
- [x] Implemented no_verified_evidence classification.
- [x] Tested five fictional employee scenarios.
- [x] Verified pending and rejected evidence is not treated as verified.
- [x] Implemented Python skill-gap service.
- [x] Python integration test passed all five classifications.

### FastAPI Backend
- [x] Created Python virtual environment.
- [x] Installed FastAPI and Uvicorn.
- [x] Installed Psycopg PostgreSQL driver.
- [x] Created backend/main.py.
- [x] Created backend/database.py.
- [x] Implemented database health endpoint.
- [x] Verified Python-to-PostgreSQL connection.
- [x] Created backend/skill_gaps.py.
- [x] Implemented skill-gap API endpoint.

**Pending:** Verify the skill-gap endpoint through Swagger UI.

---

## 3. Current Database Migrations

| Migration | Purpose | Status |
|---|---|---|
| 001_initial_schema.sql | Initial database schema | Applied |
| 002_employee_rls.sql | Employee tenant isolation | Applied |
| 003_skills_and_roles.sql | Skills and job roles | Applied |
| 004_employee_roles.sql | Employee-role assignments | Applied |

---

## 4. Current Architecture

- Frontend: React + TypeScript
- Backend: Python + FastAPI
- Database: PostgreSQL
- Data engineering: Pandas initially, PySpark and Airflow later
- Machine learning: scikit-learn and XGBoost
- Reinforcement learning: Gymnasium and Stable-Baselines3
- GenAI: RAG, LangChain and ChromaDB
- Experiment tracking: MLflow
- Infrastructure: Docker and AWS

Tools will be introduced when required.

---

## 5. Current Development Phase

### Phase 1 — Database Foundation

**Status: Core implementation completed; hardening remains.**

Remaining tasks:
- Verify role skill requirement isolation.
- Define consistent proficiency-level meanings.
- Add role requirement versioning.
- Add employee role assignment history.
- Review timestamps and data provenance.
- Review validation constraints.
- Strengthen tenant security.
- Verify migration and test commit history.

### Phase 2 — Backend APIs and Authentication

**Status: In progress.**

Completed:
- FastAPI application setup.
- PostgreSQL connection layer.
- Health endpoint.
- Python skill-gap service.
- Skill-gap API route.

Remaining:
- Verify API response using Swagger.
- Implement authentication.
- Implement organization membership authorization.
- Use trusted organization context instead of trusting URL IDs.
- Create employee APIs.
- Create company APIs.
- Add API-level tests.

**Security:** Current endpoints are for local development only.
The organization ID supplied in the URL is not authentication.
Production access must derive tenant context from verified membership.

---

## 6. Future Development Phases

| Phase | Deliverable | Status |
|---|---|---|
| 1 | Database foundation | Core completed |
| 2 | Backend APIs and authentication | In progress |
| 3 | Company and employee portals | Not started |
| 4 | Data ingestion and Bronze/Silver/Gold pipelines | Not started |
| 5 | Workforce and task-level automation analysis | Not started |
| 6 | Skill-gap analysis and demand forecasting | First feature started |
| 7 | Workforce scenario simulation | Not started |
| 8 | RL training-budget optimization | Not started |
| 9 | GenAI/RAG business assistant | Not started |
| 10 | Integration, security and deployment | Not started |

---

## 7. Engineering Principles

- Every organization-owned record must respect tenant isolation.
- Skills catalogue is shared; employee skills and role requirements are separate relationships.
- Employee-reported skills are not automatically verified.
- Public and synthetic datasets must have clear provenance.
- Job postings are demand signals, not guaranteed vacancies.
- Automation analysis operates at task level.
- Training recommendations consider future business demand.
- RL optimizes training-budget allocation, not layoffs.
- GenAI responses must use authorized platform evidence.
- Never commit .env, passwords or credentials.

---

## 8. Immediate Next Tasks

1. Test GET /organizations/{organization_id}/skill-gaps.
2. Verify the response using Swagger UI.
3. Add API integration tests.
4. Implement authentication and tenant authorization.
5. Review and strengthen database security.
6. Complete the remaining database hardening tasks.

**Next milestone:** A tested, secure FastAPI backend with organization-aware access.


