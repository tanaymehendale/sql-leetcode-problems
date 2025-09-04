-- SUM(all tiv_2016) for (tiv_2015) = atleast 1 other person
-- lat, long != to each other
-- ROUND(tiv_2016, 2)

SELECT ROUND(SUM(tiv_2016),2) AS tiv_2016
FROM Insurance i1
WHERE i1.tiv_2015 IN (
    SELECT i2.tiv_2015
        FROM Insurance i2
        WHERE i1.pid <> i2.pid
)
AND (lat, lon) NOT IN (
    SELECT i3.lat, i3.lon
        FROM Insurance i3
        WHERE i1.pid <> i3.pid
);