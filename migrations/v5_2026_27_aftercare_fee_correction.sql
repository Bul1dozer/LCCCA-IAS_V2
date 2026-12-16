-- LCCA-IAS v5: 2026/27 aftercare fee correction.
-- Apply once to existing databases. Safe to re-run.
-- In-house LCCA learners pay no aftercare registration fee, but do pay N$550/month.
-- External learners pay N$450 registration and N$1,035/month (poster rates).
-- The N$50 application form charge is not part of this billing system.

BEGIN;

UPDATE fee_items
SET name = 'After School Care - Internal LCCA Learners',
    category = 'aftercare',
    frequency = 'monthly',
    amount = 550.00,
    is_active = TRUE
WHERE name IN (
    'After School Care - Internal Learners',
    'After School Care - Internal LCCA Learners'
);

UPDATE fee_items
SET is_active = FALSE
WHERE name = 'Application Form';

COMMIT;
