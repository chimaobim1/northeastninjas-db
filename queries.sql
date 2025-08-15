-- Example Queries for NorthEastNinjas

-- Q1: Details of clients, their sites, and security arrangements in Newcastle
--     for Jan-Mar 2023 (inclusive).
-- Relational algebra intent (informal):
--   π client, site, SA(fields) (σ Location='Newcastle' ∧ StartDate>=2023-01-01 ∧ EndDate<=2023-03-31 (Client ⋈ Site ⋈ SecurityArrangement))
SELECT
  c.ClientID, c.ClientName,
  s.SiteID, s.SiteName, s.Location,
  sa.SecurityArrangementID, sa.StartDate, sa.EndDate, sa.TotalHours, sa.RatePerHour
FROM Client c
JOIN Site s ON s.ClientID = c.ClientID
JOIN SecurityArrangement sa ON sa.SiteID = s.SiteID
WHERE s.Location = 'Newcastle'
  AND sa.StartDate >= DATE '2023-01-01'
  AND sa.EndDate   <= DATE '2023-03-31'
ORDER BY c.ClientID, s.SiteID, sa.StartDate;

-- Q2: Client(s) who brought the most business in terms of TOTAL money paid in 2023.
--     (Sum payments per client across 2023, then pick the max.)
WITH sums AS (
  SELECT ClientID, SUM(AmountPaid) AS TotalPaid
  FROM Payment
  WHERE PaymentDate >= DATE '2023-01-01'
    AND PaymentDate <  DATE '2024-01-01'
  GROUP BY ClientID
),
mx AS (
  SELECT MAX(TotalPaid) AS MaxPaid FROM sums
)
SELECT c.ClientName, s.TotalPaid
FROM sums s
JOIN mx ON s.TotalPaid = mx.MaxPaid
JOIN Client c ON c.ClientID = s.ClientID;

-- Extra: Total hours and cost per site per quarter (example analytic)
SELECT
  s.SiteID, s.SiteName,
  TO_CHAR(sa.StartDate,'YYYY-"Q"Q') AS YrQtr,
  SUM(sa.TotalHours) AS Hours,
  SUM(sa.TotalHours * sa.RatePerHour) AS Cost
FROM Site s
JOIN SecurityArrangement sa ON sa.SiteID = s.SiteID
GROUP BY s.SiteID, s.SiteName, TO_CHAR(sa.StartDate,'YYYY-"Q"Q')
ORDER BY s.SiteID, YrQtr;