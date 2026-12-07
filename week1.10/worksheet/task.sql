-- W1
SELECT 
    m.membership,
    COUNT(t.trip_id) AS number_of_trips,
    ROUND(SUM(t.cost), 2) AS total_cost
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY number_of_trips DESC;

-- W2
SELECT 
    m.first_name,
    m.last_name,
    COUNT(t.trip_id) AS number_of_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(t.trip_id) > 10
ORDER BY number_of_trips DESC, m.last_name ASC;

-- W3
SELECT
    t.trip_id,
    m.last_name,
    s.name AS start_station,
    t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4
SELECT 
    s.name AS station_name,
    COUNT(t.trip_id) AS number_of_trips
FROM stations s
JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time >= '2026-11-01' 
  AND t.start_time < '2026-12-01'
GROUP BY s.station_id, s.name
HAVING COUNT(t.trip_id) > 5
ORDER BY number_of_trips DESC, s.name ASC;

-- W5
SELECT
    m.last_name,
    ROUND(SUM(t.cost), 2) AS total_cost
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY total_cost DESC;
