
# CORE — PROJECT BIBLE

## 1. Project Identity

Project Name: CORE

Full Form: Career Optimization and Resource Evolution

Category: AI-powered Workforce Intelligence Platform

Primary Objective:

Help organizations understand workforce changes caused by AI automation and identify evidence-based opportunities for workforce adaptation, reskilling, redeployment, and future planning.

## 2. The Problem

AI automation changes the amount and type of work employees perform.

For example:

A company has 200 employees.
AI automation reduces the workload of certain departments.

The company must understand:

- How much work remains?
- Which tasks are automated?
- Which employees have available capacity?
- Which skills are missing?
- Is there additional internal work?
- Are there genuine opportunities for redeployment?
- What training is economically feasible?
- What happens if the company does nothing?

CORE will model these questions rather than assume every affected employee can automatically be retrained into another position.

## 3. Target Users

### A. Organizations

Companies use CORE to:

- Upload workforce data.
- Manage departments and job roles.
- Define tasks and workloads.
- Analyze automation exposure.
- Forecast future skill requirements.
- Simulate workforce scenarios.
- Evaluate training investments.
- Explore redeployment opportunities.

### B. Employees

Employees use CORE to:

- Create professional profiles.
- Add skills and experience.
- Upload certifications.
- Complete skill assessments.
- Express career interests.
- Explore potential career paths.
- Discover skill gaps.
- View recommended learning opportunities.

Employees should have control over their profiles and appropriate visibility into how their information is used.

## 4. Main Functional Modules

### Module 1: Workforce Management

Manage organizations, departments, employees, job roles, and workforce information.

### Module 2: Employee Skill Intelligence

Maintain employee skill profiles, proficiency levels, certifications, evidence, and assessments.

### Module 3: Task-Level Automation Analysis

Analyze individual tasks rather than assuming that every employee in a job role performs identical work.

Estimate automation exposure using task characteristics and company-specific evidence.

### Module 4: Skill Gap Analysis

Compare employee capabilities against the skills required by potential future roles.

Identify transferable skills and missing competencies.

### Module 5: Workforce Demand Forecasting

Forecast future skill and occupational demand using historical workforce data and external market indicators.

### Module 6: Workforce Simulation

Allow organizations to test scenarios such as:

- Increased AI automation.
- Reduced departmental workload.
- Changes in business demand.
- Employee redeployment.
- Training investments.
- Hiring restrictions.

### Module 7: Reinforcement Learning

Develop an experimental agent to allocate limited training budgets and training seats over time.

The agent should consider:

- Training costs.
- Training duration.
- Available seats.
- Skill prerequisites.
- Workforce demand.
- Employee eligibility.
- Remaining workload.

Compare the agent against rule-based and mathematical optimization baselines.

RL must not independently make decisions about layoffs.

### Module 8: Generative AI Assistant

Build a RAG-based assistant that answers organizational questions using approved workforce records, training information, market data, and simulation results.

It should explain recommendations and identify uncertainty rather than invent facts.

## 5. Data Strategy

Initial development will use:

1. Public occupational datasets.
2. Public skill taxonomies.
3. Public job-market datasets where available.
4. Clearly labeled synthetic employee records.

Potential sources:

- O*NET: https://www.onetcenter.org/database.html
- ESCO: https://esco.ec.europa.eu/en/use-esco/download
- World Bank: https://data.worldbank.org/
- Kaggle: https://www.kaggle.com/datasets

Public job postings are external market signals, not guaranteed vacancies or confirmed hiring demand.

Real company data will be introduced through authorized uploads and employee self-service.

## 6. Data Engineering Architecture

CORE will use the Medallion Architecture.

### Bronze Layer

- Preserve raw uploaded files.
- Record source information.
- Store ingestion timestamps.
- Maintain import history.
- Avoid destructive transformations.

### Silver Layer

- Validate records.
- Normalize job titles.
- Standardize skills.
- Resolve duplicates.
- Establish relationships.
- Track data quality issues.

### Gold Layer

- Employee skill profiles.
- Department-level skill gaps.
- Automation exposure summaries.
- Workforce demand aggregates.
- Training demand indicators.

PostgreSQL will serve as the primary relational database.

## 7. Data Onboarding

CORE supports two onboarding methods.

### Company Upload

- CSV and Excel uploads.
- Standard templates.
- File validation.
- Duplicate detection.
- Preview before importing.
- Import error reporting.

### Employee Self-Service

- Employee profile creation.
- Skill updates.
- Certification uploads.
- Assessments.
- Career preferences.
- Verification workflows.

## 8. Multi-Tenant Architecture

CORE is designed as a multi-tenant SaaS platform.

Every organization-owned record must be associated with its organization.

Important requirements:

- Organization-level data isolation.
- Role-based access control.
- Secure authentication.
- Employee-specific permissions.
- Audit logging.
- Consent and data governance.

Users and employees will be represented separately.

## 9. Proposed Technology Stack

Frontend:
- React
- TypeScript

Backend:
- Python
- FastAPI

Database:
- PostgreSQL

Data Engineering:
- Pandas
- PySpark
- Apache Airflow

Machine Learning:
- Scikit-learn
- XGBoost

Reinforcement Learning:
- Gymnasium
- Stable-Baselines3

Generative AI:
- LangChain
- RAG
- Groq API

Vector Database:
- ChromaDB

MLOps:
- MLflow

Infrastructure:
- Docker
- AWS

## 10. Development Phases

### Phase 1 — Project Foundation
- Repository setup.
- Documentation.
- Architecture.
- Database design.

### Phase 2 — Backend and Database
- Authentication.
- Organizations.
- Departments.
- Employees.
- Skills.
- Roles.
- Tasks.
- Multi-tenant security.

### Phase 3 — Data Engineering
- CSV/Excel ingestion.
- Bronze layer.
- Silver layer.
- Gold layer.
- Data quality checks.

### Phase 4 — Analytics and Machine Learning
- Workforce analytics.
- Skill gap analysis.
- Demand forecasting.
- Model evaluation.

### Phase 5 — Workforce Simulation
- Scenario engine.
- Capacity calculations.
- Redeployment analysis.
- Baseline optimization.

### Phase 6 — Reinforcement Learning
- Environment design.
- Reward function.
- Agent training.
- Baseline comparison.

### Phase 7 — Generative AI
- Document processing.
- Embeddings.
- Vector database.
- RAG assistant.
- Evaluation and grounding.

### Phase 8 — Frontend
- Company portal.
- Employee portal.
- Dashboards.
- Scenario studio.

### Phase 9 — Testing and Deployment
- Automated testing.
- Security testing.
- Docker.
- Cloud deployment.
- Documentation.

## 11. Important Product Principles

1. Do not assume automation means complete job replacement.
2. Analyze work at task level.
3. Do not assume reskilling guarantees employment.
4. Distinguish actual business demand from predicted market demand.
5. Protect employee data.
6. Keep organizational data isolated.
7. Explain model uncertainty.
8. Compare advanced models against simpler baselines.
9. Do not allow an AI model to make autonomous layoff decisions.
10. Prioritize measurable outcomes over impressive-looking AI features.

## 12. Definition of Success

CORE should demonstrate that it can:

- Ingest and validate workforce data.
- Build reliable employee skill profiles.
- Quantify task-level automation exposure.
- Identify skill gaps.
- Forecast workforce demand.
- Simulate workforce scenarios.
- Evaluate training allocation strategies.
- Explain results through a grounded AI assistant.
- Provide secure company and employee experiences.

The objective is a technically credible, measurable, and deployable SaaS platform.
