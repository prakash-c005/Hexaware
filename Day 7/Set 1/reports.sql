-- DAY 7 SET 1: LOGISTICS SHIPMENT ANALYSIS
-- Assumed tables: hubs(hub_id,hub_name), carriers(carrier_id,carrier_name),
-- customers(customer_id,customer_name), employees(employee_id,employee_name,supervisor_id),
-- shipments(shipment_id,customer_id,carrier_id,origin_hub_id,destination_hub_id,expected_delivery_date,delivered_date,shipping_cost)
-- delivery_events(event_id,shipment_id,event_time,event_status)

-- Q1 Delayed shipments (>2 days) and carrier names: INNER JOIN
SELECT s.shipment_id,c.carrier_name,s.expected_delivery_date,s.delivered_date,
 DATEDIFF(DAY,s.expected_delivery_date,COALESCE(s.delivered_date,CAST(GETDATE() AS date))) AS delay_days
FROM shipments s INNER JOIN carriers c ON c.carrier_id=s.carrier_id
WHERE COALESCE(s.delivered_date,CAST(GETDATE() AS date))>DATEADD(DAY,2,s.expected_delivery_date);

-- Q2 Hubs with no outbound shipments: LEFT JOIN
SELECT h.hub_id,h.hub_name FROM hubs h
LEFT JOIN shipments s ON s.origin_hub_id=h.hub_id WHERE s.shipment_id IS NULL;

-- Q3 Employees and supervisors: SELF LEFT JOIN
SELECT e.employee_id,e.employee_name,m.employee_name AS supervisor_name
FROM employees e LEFT JOIN employees m ON e.supervisor_id=m.employee_id;

-- Q4 All hubs and shipments, including unmatched rows: FULL OUTER JOIN
SELECT h.hub_name,s.shipment_id FROM hubs h
FULL OUTER JOIN shipments s ON s.origin_hub_id=h.hub_id;

-- Q5 Shipment, customer and destination hub details: INNER JOIN
SELECT s.shipment_id,c.customer_name,h.hub_name AS destination_hub
FROM shipments s JOIN customers c ON c.customer_id=s.customer_id
JOIN hubs h ON h.hub_id=s.destination_hub_id;

-- Q6 Customers who shipped to every hub: nested NOT EXISTS
SELECT c.customer_id,c.customer_name FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM hubs h WHERE NOT EXISTS
 (SELECT 1 FROM shipments s WHERE s.customer_id=c.customer_id AND s.destination_hub_id=h.hub_id));

-- Q7 Carriers whose average delay is above the overall average: ANY
WITH D AS (
 SELECT carrier_id,AVG(CAST(DATEDIFF(DAY,expected_delivery_date,delivered_date) AS decimal(10,2))) avg_delay
 FROM shipments WHERE delivered_date IS NOT NULL GROUP BY carrier_id
), O AS (
 SELECT AVG(CAST(DATEDIFF(DAY,expected_delivery_date,delivered_date) AS decimal(10,2))) avg_delay
 FROM shipments WHERE delivered_date IS NOT NULL
)
SELECT c.carrier_name,d.avg_delay FROM D d JOIN carriers c ON c.carrier_id=d.carrier_id
WHERE d.avg_delay > ANY(SELECT avg_delay FROM O);

-- Q8 Carriers whose average delay is greater than ALL hub average delays
WITH CD AS (
 SELECT carrier_id,AVG(CAST(DATEDIFF(DAY,expected_delivery_date,delivered_date) AS decimal(10,2))) avg_delay
 FROM shipments WHERE delivered_date IS NOT NULL GROUP BY carrier_id
), HD AS (
 SELECT origin_hub_id,AVG(CAST(DATEDIFF(DAY,expected_delivery_date,delivered_date) AS decimal(10,2))) avg_delay
 FROM shipments WHERE delivered_date IS NOT NULL GROUP BY origin_hub_id
)
SELECT c.carrier_name,cd.avg_delay FROM CD cd JOIN carriers c ON c.carrier_id=cd.carrier_id
WHERE cd.avg_delay > ALL(SELECT avg_delay FROM HD);

-- Q9 Subquery rewritten as JOIN: customers who have shipments
SELECT customer_id,customer_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM shipments);
SELECT DISTINCT c.customer_id,c.customer_name FROM customers c
JOIN shipments s ON s.customer_id=c.customer_id;

-- Q10 Second-highest distinct shipping cost per hub: nested subquery
SELECT h.hub_id,h.hub_name,
 (SELECT MAX(s1.shipping_cost) FROM shipments s1 WHERE s1.origin_hub_id=h.hub_id
  AND s1.shipping_cost < (SELECT MAX(s2.shipping_cost) FROM shipments s2 WHERE s2.origin_hub_id=h.hub_id))
 AS second_highest_shipping_cost
FROM hubs h;
