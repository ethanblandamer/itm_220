-- query 1 
SELECT CONCAT(UPPER(CONCAT(c.first_name, ' ', c.last_name)), ' — ', g.game_name, ' (', co.console_name, ')') AS description,
gc.condition_name AS `condition`,
ROUND(s.unit_price - COALESCE(s.discount, 0), 0) AS rounded_price
FROM sale s
JOIN customer c
ON s.customer_id = c.customer_id
JOIN game_edition ge
ON s.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN console co
ON ge.console_id = co.console_id
JOIN game_condition gc
ON ge.condition_id = gc.condition_id
ORDER BY s.sale_id;

-- query 2
SELECT g.game_name, co.console_name AS console,
gc.condition_name AS `condition`,
i.quantity_on_hand, i.reorder_level,
CASE
    WHEN i.quantity_on_hand = 0 THEN 'URGENT'
    ELSE 'REORDER'
END AS priority
FROM inventory i
JOIN game_edition ge
ON i.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN console co
ON ge.console_id = co.console_id
JOIN game_condition gc
ON ge.condition_id = gc.condition_id
WHERE i.quantity_on_hand <= i.reorder_level
ORDER BY g.game_name;

-- query 3
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
CONCAT(g.game_name, ' (', gr.genre_name, ')') AS game_genre_desc,
DATE_FORMAT(s.sale_date, '%M %Y') AS sale_month_year
FROM sale s
JOIN customer c
ON s.customer_id = c.customer_id
JOIN game_edition ge
ON s.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN genre gr
ON g.genre_id = gr.genre_id
ORDER BY s.sale_id;

-- query 4
SELECT s.sale_date, ca.cashier_name AS cashier,
st.store_location,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
g.game_name, co.console_name AS console,
gc.condition_name AS `condition`,
ROUND(s.unit_price - COALESCE(s.discount, 0), 2) AS final_price
FROM sale s
JOIN cashier ca
ON s.cashier_id = ca.cashier_id
JOIN store st
ON s.store_id = st.store_id
JOIN customer c
ON s.customer_id = c.customer_id
JOIN game_edition ge
ON s.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN console co
ON ge.console_id = co.console_id
JOIN game_condition gc
ON ge.condition_id = gc.condition_id
ORDER BY s.sale_date, s.sale_id;

-- stretch query 1
SELECT CONCAT(c.first_name, ' ', c.last_name, ' bought ', g.game_name) AS description,
st.store_location, ca.cashier_name AS cashier,
CASE
    WHEN st.store_location = 'Boise' THEN 'Local'
    ELSE 'Remote'
END AS local_flag
FROM sale s
JOIN customer c
ON s.customer_id = c.customer_id
JOIN game_edition ge
ON s.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN store st
ON s.store_id = st.store_id
JOIN cashier ca
ON s.cashier_id = ca.cashier_id
ORDER BY s.sale_id;

-- stretch query 2
SELECT g.game_name, gr.genre_name AS genre,
co.console_name AS console,
gc.condition_name AS `condition`,
i.quantity_on_hand, i.reorder_level, p.list_price,
CASE
    WHEN i.quantity_on_hand <= i.reorder_level THEN 'REORDER'
    ELSE 'OK'
END AS stock_status,
CASE
    WHEN p.list_price < 30 THEN 'Budget'
    WHEN p.list_price < 50 THEN 'Standard'
    ELSE 'Premium'
END AS price_tier
FROM inventory i
JOIN game_edition ge
ON i.edition_id = ge.edition_id
JOIN game g
ON ge.game_id = g.game_id
JOIN genre gr
ON g.genre_id = gr.genre_id
JOIN console co
ON ge.console_id = co.console_id
JOIN game_condition gc
ON ge.condition_id = gc.condition_id
JOIN pricing p
ON ge.edition_id = p.edition_id
ORDER BY g.game_id, ge.edition_id;