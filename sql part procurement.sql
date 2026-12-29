-- DROP TABLE IF EXISTS government_tenders;
-- CREATE TABLE government_tenders (
--     "Tender_no." TEXT,
--     tender_description TEXT,
--     agency TEXT,
--     award_date DATE,
--     tender_detail_status TEXT,
--     supplier_name TEXT,
--     awarded_amt DECIMAL(20, 2),
--     "Category" TEXT
-- );


-- The Sanity Check
SELECT * 
FROM government_tenders 
LIMIT 10;


-- Market Sizing Analysis (Category Breakdown)
SELECT 
    "Category", 
    COUNT("Tender_no.") AS total_tenders,
    SUM(awarded_amt) AS total_money_spent
FROM government_tenders
GROUP BY "Category"
ORDER BY total_money_spent DESC;


-- The Target Client List (Top Agencies)
SELECT 
    agency, 
    SUM(awarded_amt) AS total_spent
FROM government_tenders
WHERE awarded_amt > 0
GROUP BY agency
ORDER BY total_spent DESC
LIMIT 5


-- Competitor Analysis (Top Suppliers)
SELECT 
    supplier_name,
    COUNT("Tender_no.") AS contracts_won,
    SUM(awarded_amt) AS total_earnings
FROM government_tenders
WHERE supplier_name != 'Unknown' AND awarded_amt > 0
GROUP BY supplier_name
ORDER BY total_earnings DESC
LIMIT 10;


-- The Bidding Sweet Spot
SELECT 
    "Category",
    AVG(awarded_amt) AS average_winning_bid,
    MAX(awarded_amt) AS highest_winning_bid,
    MIN(awarded_amt) AS lowest_winning_bid
FROM government_tenders
WHERE "Category" = 'IT & Software' AND awarded_amt > 0
GROUP BY "Category";