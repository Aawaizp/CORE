
# CORE — Current Project Status

**Project:** Career Optimization and Resource Evolution (CORE)  
**Description:** AI-powered workforce intelligence and transformation platform.  
**Repository:** https://github.com/Aawaizp/CORE  
**Current phase:** Database Foundation  
**Last updated:** 31 December 2026

---

## 1. Project objective

CORE helps organizations understand how automation affects individual work tasks and plan workforce transitions through:

- Task-level automation analysis.
- Employee skill-gap analysis.
- Future workforce demand forecasting.
- Workforce transition simulations.
- Training and redeployment recommendations.
- Reinforcement learning for training-budget allocation.
- A GenAI/RAG assistant for business insights.

CORE must support evidence-based workforce decisions. AI must not autonomously decide employee layoffs.

## 2. Completed work

### Project foundation
- [x] Created GitHub repository.
- [x] Established project folder structure.
- [x] Created PROJECT_BIBLE.md.
- [x] Created README.md.
- [x] Created architecture documentation.
- [x] Created database design documentation.

### Infrastructure
- [x] Installed Docker Desktop.
- [x] Configured PostgreSQL 17 using Docker Compose.
- [x] Created the CORE database.
- [x] Verified PostgreSQL connectivity.

### Database foundation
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
- [x] Composite foreign keys to prevent cross-company relationships.

### Database testing
- [x] Employee cross-company relationship test.
- [x] Employee row-level security read/update test.
- [x] Cross-company employee insert rejection test.
- [x] Cross-company employee skill insert rejection test.
- [x] Same-company employee role assignment test.
- [x] Cross-company employee role assignment rejection test.

## 3. Current database migrations

| Migration | Purpose | Status |
|---|---|---|
| 001_initial_schema.sql | Initial database schema | Applied |
| 002_employee_rls.sql | Employee tenant isolation | Applied |
| 003_skills_and_roles.sql | Skills, job roles and skill relationships | Applied |
| 004_employee_roles.sql | Employee-to-role assignments | Applied |

**Important:** Migrations 003 and 004 have been applied locally. Their Git commit/push status still needs confirmation.

## 4. Current architecture

- Frontend: React + TypeScript
- Backend: Python + FastAPI
- Database: PostgreSQL
- Data engineering: Pandas initially, PySpark and Airflow later
- Machine learning: scikit-learn and XGBoost
- Reinforcement learning: Gymnasium and Stable-Baselines3
- GenAI: RAG, LangChain and ChromaDB
- Experiment tracking: MLflow
- Infrastructure: Docker and AWS

Tools will be introduced when required, not all at once.

## 5. Current development phase

**Phase 1 — Database Foundation**

The initial organization, employee, skills and role relationships are implemented.

Remaining database work:
- Verify role skill requirement isolation.
- Define consistent proficiency-level meanings.
- Add role requirement versioning and employee role assignment history.
- Review timestamps, data provenance and validation constraints.
- Review and strengthen tenant security before production.
- Maintain migration and test documentation.

## 6. Immediate next tasks

1. Confirm Git status and commit/push migrations 003 and 004 and tests 004 and 005.
2. Test role_skills tenant isolation.
3. Complete the database model.
4. Begin FastAPI backend development.
5. Implement authentication and organization-aware access.
6. Build employee and company APIs.

## 7. Future development phases

| Phase | Major deliverable | Status |
|---|---|---|
| 1 | Database foundation | In progress |
| 2 | Backend APIs and authentication | Not started |
| 3 | Company and employee portals | Not started |
| 4 | Data ingestion and Bronze/Silver/Gold pipelines | Not started |
| 5 | Workforce and task-level automation analysis | Not started |
| 6 | Skill-gap analysis and demand forecasting | Not started |
| 7 | Workforce scenario simulation | Not started |
| 8 | RL training-budget optimization | Not started |
| 9 | GenAI/RAG business assistant | Not started |
| 10 | Integration, testing, security and deployment | Not started |

## 8. Important engineering principles

- Every organization-owned record must respect tenant isolation.
- The skills catalogue is shared; employee skills and role requirements are separate relationships.
- Employee-reported skills are not automatically verified.
- Public datasets and synthetic datasets must have clear provenance.
- Job postings are demand signals, not guaranteed vacancies.
- Automation analysis must operate at task level.
- Training recommendations must consider actual future business demand.
- RL can optimize training-budget allocation but cannot autonomously decide layoffs.
- GenAI answers must be grounded in authorized platform evidence.
- Never commit `.env`, passwords or credentials.

---

**Next milestone:** Complete and validate the database foundation, then begin FastAPI backend development.
