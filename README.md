# Recruitment Funnel Analytics (SQL)

A SQL case study analyzing a recruitment funnel — sourcing channel performance, time-to-fill, department hiring volume, and conversion rates — using a synthetic dataset of 40 candidates across 8 roles and 6 sourcing channels.

## Why this project

As a Talent Acquisition specialist, I wanted to go beyond recruitment execution and show I can answer the questions a hiring manager or TA lead actually asks: *which channels are working, where is time being lost, and which roles are hardest to fill.* This project applies SQL directly to that use case.

## Schema

**candidates** — one row per applicant
| column | type | description |
|---|---|---|
| id | INTEGER | primary key |
| name | TEXT | candidate name |
| role | TEXT | role applied for |
| source | TEXT | sourcing channel (LinkedIn, Naukri, Referral, Reddit, Behance, Company Website) |
| status | TEXT | Hired / Rejected / In Progress / Offer Sent / Withdrew |
| days_to_fill | INTEGER | days from application to resolution |
| date_applied | TEXT | application date |

**role_lookup** — one row per role
| column | type | description |
|---|---|---|
| role | TEXT | primary key |
| department | TEXT | owning department |
| hiring_manager | TEXT | department hiring manager |

## Business questions answered

1. Which sourcing channels produce the most actual hires?
2. Which sourcing channels fill roles fastest, on average?
3. Which departments are hiring the most right now?
4. Which roles take the longest to fill?
5. Which sourcing channels convert applicants into hires most efficiently?
6. Which hires took the longest to close, and for which roles?
7. Which sourcing channels bring meaningful candidate volume?

Full commented queries: [`queries.sql`](./queries.sql)

## Key findings

- **LinkedIn and Company Website had the highest conversion rates (50%)** — despite Referral bringing in the most total applicants (9), it converted the worst (11.1%), suggesting referral volume isn't translating to quality hires in this dataset.
- **Naukri had the fastest average time-to-fill (25.9 days)** among channels with meaningful volume, while Reddit was the slowest (32.4 days).
- **Data Analyst and Backend Engineer roles took the longest to fill on average** (34.4 and 33.0 days) — these are the roles most likely to need proactive pipeline-building rather than reactive sourcing.
- **Marketing led hiring volume by department** in this period, followed by People and Engineering.

## How to run it

```bash
sqlite3 recruitment.db < schema.sql
sqlite3 recruitment.db < seed_data.sql
sqlite3 recruitment.db < queries.sql
```

Or load `schema.sql` and `seed_data.sql` into any SQL environment (DB Browser for SQLite, PostgreSQL, MySQL — minor syntax differences may apply).

## Skills demonstrated

`SELECT` · `WHERE` · `GROUP BY` · `JOIN` · `ORDER BY` · `LIMIT` · `HAVING` · `CASE WHEN` conditional aggregation · translating business questions into SQL queries

## About

Built by Srishti Mehrotra — Talent Acquisition Specialist exploring AI-augmented recruiting and people analytics. [LinkedIn](https://linkedin.com/in/srishtimehrotra)
