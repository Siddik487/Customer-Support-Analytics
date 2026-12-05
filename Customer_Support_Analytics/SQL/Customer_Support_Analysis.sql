SHOW TABLES FROM customer_support_analytics;

SELECT COUNT(*) AS Total_Tickets
FROM `support-tickets`;
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT `ticket_id`) AS Unique_Tickets
FROM `support-tickets`; 
SELECT
    priority,
    COUNT(*) AS Total_Tickets
FROM `support-tickets`
GROUP BY priority
ORDER BY Total_Tickets DESC;
SELECT
    channel,
    COUNT(*) AS Total_Tickets
FROM `support-tickets`
GROUP BY channel
ORDER BY Total_Tickets DESC; 
SELECT
    queue,
    COUNT(*) AS Total_Tickets
FROM `support-tickets`
GROUP BY queue
ORDER BY Total_Tickets DESC; 
SELECT
    CASE
        WHEN resolved_at IS NULL THEN 'Unresolved'
        ELSE 'Resolved'
    END AS Ticket_Status,
    COUNT(*) AS Total_Tickets
FROM `support-tickets`
GROUP BY Ticket_Status; 
SELECT
    channel,
    ROUND(AVG(first_response_min), 2) AS Avg_Response_Minutes
FROM `support-tickets`
WHERE first_response_min IS NOT NULL
GROUP BY channel
ORDER BY Avg_Response_Minutes ASC; 
SELECT
    queue,
    ROUND(
        AVG(TIMESTAMPDIFF(MINUTE, opened_at, resolved_at)) / 60,
        2
    ) AS Avg_Resolution_Hours
FROM `support-tickets`
WHERE resolved_at IS NOT NULL
GROUP BY queue
ORDER BY Avg_Resolution_Hours ASC; 
SELECT
    queue,
    COUNT(*) AS Total_Tickets,
    SUM(CASE WHEN reopened = 1 THEN 1 ELSE 0 END) AS Reopened_Tickets,
    ROUND(
        SUM(CASE WHEN reopened = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Reopened_Percentage
FROM `support-tickets`
GROUP BY queue
ORDER BY Reopened_Percentage DESC; 
SELECT
    channel,
    COUNT(csat) AS Rating_Count,
    ROUND(AVG(csat), 2) AS Average_Customer_Rating
FROM `support-tickets`
GROUP BY channel
ORDER BY Average_Customer_Rating DESC;
SELECT
    csat AS Customer_Rating,
    COUNT(*) AS Total_Tickets,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM `support-tickets`
         WHERE csat IS NOT NULL),
        2
    ) AS Rating_Percentage
FROM `support-tickets`
WHERE csat IS NOT NULL
GROUP BY csat
ORDER BY csat; 
SELECT
    YEAR(opened_at) AS Ticket_Year,
    MONTHNAME(opened_at) AS Ticket_Month,
    MONTH(opened_at) AS Month_Number,
    COUNT(*) AS Total_Tickets
FROM `support-tickets`
GROUP BY
    YEAR(opened_at),
    MONTH(opened_at),
    MONTHNAME(opened_at)
ORDER BY
    Ticket_Year,
    Month_Number; 
    SELECT
    subject,
    COUNT(*) AS Total_Complaints
FROM `support-tickets`
GROUP BY subject
ORDER BY Total_Complaints DESC
LIMIT 10; 
SELECT
    priority,
    COUNT(*) AS Unresolved_Tickets
FROM `support-tickets`
WHERE resolved_at IS NULL
GROUP BY priority
ORDER BY Unresolved_Tickets DESC; 
SELECT
    queue,
    COUNT(csat) AS Rating_Count,
    ROUND(AVG(csat), 2) AS Average_Rating
FROM `support-tickets`
WHERE csat IS NOT NULL
GROUP BY queue
ORDER BY Average_Rating DESC; 
SELECT
    COUNT(*) AS Total_Tickets,
    SUM(CASE WHEN reopened = 1 THEN 1 ELSE 0 END) AS Reopened_Tickets,
    ROUND(
        SUM(CASE WHEN reopened = 1 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS Reopened_Rate_Percentage
FROM `support-tickets`; 
SELECT
    YEAR(opened_at) AS Ticket_Year,
    MONTH(opened_at) AS Month_Number,
    MONTHNAME(opened_at) AS Ticket_Month,
    COUNT(csat) AS Rating_Count,
    ROUND(AVG(csat), 2) AS Average_Rating
FROM `support-tickets`
WHERE csat IS NOT NULL
GROUP BY
    YEAR(opened_at),
    MONTH(opened_at),
    MONTHNAME(opened_at)
ORDER BY
    Ticket_Year,
    Month_Number;