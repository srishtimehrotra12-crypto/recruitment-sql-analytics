-- Recruitment Funnel Analytics — Queries
-- Each query answers a real hiring question a TA/HR analyst gets asked.

-- Q1: Which sourcing channels are producing the most actual hires?
SELECT source, COUNT(*) AS hires
FROM candidates
WHERE status = 'Hired'
GROUP BY source
ORDER BY hires DESC;

-- Q2: Which sourcing channels fill roles fastest, on average?
SELECT source, ROUND(AVG(days_to_fill), 1) AS avg_days
FROM candidates
GROUP BY source
ORDER BY avg_days;

-- Q3: Which departments are hiring the most right now?
SELECT r.department, COUNT(*) AS hires
FROM candidates c
JOIN role_lookup r ON c.role = r.role
WHERE c.status = 'Hired'
GROUP BY r.department
ORDER BY hires DESC;

-- Q4: Which roles take the longest to fill, on average?
SELECT role, ROUND(AVG(days_to_fill), 1) AS avg_days
FROM candidates
GROUP BY role
ORDER BY avg_days DESC;

-- Q5: Which sourcing channels convert applicants into hires most efficiently?
-- (CASE WHEN turns a row-level condition into a 1/0 flag so it can be summed —
--  this is how you build a percentage out of raw counts.)
SELECT
    source,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN status = 'Hired' THEN 1 ELSE 0 END) AS hired,
    ROUND(100.0 * SUM(CASE WHEN status = 'Hired' THEN 1 ELSE 0 END) / COUNT(*), 1) AS conversion_pct
FROM candidates
GROUP BY source
ORDER BY conversion_pct DESC;

-- Q6: Which 5 hires took the longest to close, and for which roles?
SELECT name, role, days_to_fill
FROM candidates
ORDER BY days_to_fill DESC
LIMIT 5;

-- Q7: Which sourcing channels bring in a meaningful volume of candidates (more than 5)?
-- (HAVING filters groups after they're built — WHERE can't do this, since
--  at the row level there's no "group size" to filter on yet.)
SELECT source, COUNT(*) AS total
FROM candidates
GROUP BY source
HAVING COUNT(*) > 5;
