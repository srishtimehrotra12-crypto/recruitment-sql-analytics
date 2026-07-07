-- Recruitment Funnel Analytics — Schema
-- Two tables: candidates (one row per applicant) and role_lookup (role → department/manager mapping)

CREATE TABLE candidates (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    role TEXT NOT NULL,
    source TEXT NOT NULL,
    status TEXT NOT NULL,
    days_to_fill INTEGER,
    date_applied TEXT
);

CREATE TABLE role_lookup (
    role TEXT PRIMARY KEY,
    department TEXT NOT NULL,
    hiring_manager TEXT NOT NULL
);
