
# CORE — System Architecture

## Request flow

Company portal and employee portal send requests to the FastAPI backend.
The backend authenticates the user, checks organization membership and
permissions, then reads or writes PostgreSQL.

## Data flow

1. Company uploads enter the Bronze layer as raw source data.
2. Silver validates records, standardizes skills and roles, and flags errors.
3. Gold produces approved aggregates for workforce analytics.
4. Forecasting and simulation consume versioned Gold datasets.
5. The training allocation agent runs in a simulated environment and is
   evaluated against simpler planning methods.
6. The RAG assistant retrieves authorized records and simulation results,
   cites its sources, and states uncertainty.

## Security boundaries

- Enforce organization isolation in the backend and database.
- Restrict employees to their own profiles and permitted resources.
- Audit imports, profile changes, and access to sensitive records.
- Keep credentials out of Git and model inputs.
- Require human review for workforce decisions. CORE does not make
  autonomous layoff decisions.

## First implementation milestone

Build organization, user, and employee records in PostgreSQL. Verify that
one organization cannot access another organization's data before adding
CSV/Excel ingestion.
