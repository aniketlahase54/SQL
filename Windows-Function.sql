-- Aggregate Function with OVER()
-- Find all the students who have marks higher than the avg marks of
-- their respective branch

select *,
avg(marks) over (partition by branch ) avg_marks
from marks;


-- RANK/DENSE_RANK/ROW_NUMBER
-- 1. Find top 2 most paying customers of each month
SELECT *
FROM (
    SELECT 
        MONTHNAME(date) AS month,
        user_id,
        SUM(amount) AS total,
        RANK() OVER (
            PARTITION BY MONTHNAME(date)
            ORDER BY SUM(amount) DESC
        ) AS month_rank
    FROM orders
    GROUP BY MONTHNAME(date), user_id
) t
WHERE t.month_rank < 3
ORDER BY month DESC, month_rank ASC;


-- 2. Create roll no from branch and marks
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY branch
           ORDER BY marks DESC
       ) AS roll_no
FROM marks;

-- FIRST_VALUE/LAST VALUE/NTH_VALUE
-- 1. Find the branch toppers
SELECT *,
       FIRST_VALUE(name) OVER (
           PARTITION BY branch
           ORDER BY marks DESC
       ) AS branch_topper
FROM marks;

-- FRAME Clause
-- 2. Find the last guy of each branch
SELECT *,
       LAST_VALUE(name) OVER (
           PARTITION BY branch
           ORDER BY marks DESC
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
       ) AS last_guy
FROM marks;


-- 3. Find the 2nd last guy of each branch
SELECT *,
       NTH_VALUE(name,3) OVER (
           PARTITION BY branch
           ORDER BY marks DESC
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
       ) AS last_guy
FROM marks;

-- LEAD & LAG
-- Find the MoM revenue growth of Zomato
SELECT 
    MONTHNAME(date) AS month,
    SUM(amount) AS revenue,
    (
        SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY MONTH(date))
    ) / LAG(SUM(amount)) OVER (ORDER BY MONTH(date))*100 AS mom_growth
FROM orders
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY MONTH(date) ASC;


