-- Q1: Total Revenue by Sales Channel
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel;

-- Q3: Monthly Profit/Loss (Revenue - Expenses)
SELECT 
    COALESCE(s.month, e.month) AS report_month,
    (COALESCE(s.rev, 0) - COALESCE(e.exp, 0)) AS profit_or_loss
FROM 
    (SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month, SUM(amount) AS rev FROM clinic_sales GROUP BY month) s
LEFT JOIN 
    (SELECT DATE_FORMAT(expense_date, '%Y-%m') AS month, SUM(amount) AS exp FROM expenses GROUP BY month) e 
ON s.month = e.month;