# Write your MySQL query statement below
SELECT R.contest_id, ROUND((COUNT(DISTINCT(u.user_id))*100.00) / (SELECT COUNT(DISTINCT user_id) FROM Users),2) AS percentage
FROM Users u
JOIN Register R ON u.user_id = R.user_id
GROUP BY R.contest_id
ORDER BY ROUND((COUNT(DISTINCT(u.user_id))*100.00) / (SELECT COUNT(DISTINCT user_id) FROM Users),2) DESC, R.contest_id ASC;