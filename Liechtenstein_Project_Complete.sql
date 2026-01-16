-- CS621 SPATIAL DATABASES PROJECT
-- Student: 25251229  (p260067)
-- Project: Liechtenstein's Luxury Landscape Analysis


SET search_path TO p260067, public;


-- PART 1: CREATE TABLES

-- Table 1: Luxury Hotels
DROP TABLE IF EXISTS luxury_hotels CASCADE;
CREATE TABLE luxury_hotels (
    hotel_id SERIAL PRIMARY KEY,
    osm_id BIGINT,
    code INTEGER,
    fclass VARCHAR(50),
    name VARCHAR(200),
    x NUMERIC(10,6),
    y NUMERIC(10,6),
    geom GEOMETRY(Point, 4326)
);
CREATE INDEX idx_hotels_geom ON luxury_hotels USING GIST(geom);

-- Table 2: Restaurants
DROP TABLE IF EXISTS restaurants CASCADE;
CREATE TABLE restaurants (
    rest_id SERIAL PRIMARY KEY,
    osm_id BIGINT,
    code INTEGER,
    fclass VARCHAR(50),
    name VARCHAR(200),
    x NUMERIC(10,6),
    y NUMERIC(10,6),
    geom GEOMETRY(Point, 4326)
);
CREATE INDEX idx_restaurants_geom ON restaurants USING GIST(geom);

-- Table 3: Financial Institutions
DROP TABLE IF EXISTS financial_institutions CASCADE;
CREATE TABLE financial_institutions (
    fin_id SERIAL PRIMARY KEY,
    osm_id BIGINT,
    code INTEGER,
    fclass VARCHAR(50),
    name VARCHAR(200),
    x NUMERIC(10,6),
    y NUMERIC(10,6),
    geom GEOMETRY(Point, 4326)
);
CREATE INDEX idx_financial_geom ON financial_institutions USING GIST(geom);

-- PART 2: INSERT DATA

-- Insert Hotels (8 hotels)
INSERT INTO luxury_hotels (osm_id, code, fclass, name, x, y, geom) VALUES
(9522819, 2401, 'hotel', 'Residence Hotel', 9.522162, 47.1065717, ST_SetSRID(ST_MakePoint(9.522162, 47.1065717), 4326)),
(9523371, 2401, 'hotel', 'Park-Hotel Sonnenhof', 9.522495, 47.1407799, ST_SetSRID(ST_MakePoint(9.522495, 47.1407799), 4326)),
(9518795, 2401, 'hotel', 'Hotel-Gasthof Löwen', 9.5228179, 47.1406122, ST_SetSRID(ST_MakePoint(9.5228179, 47.1406122), 4326)),
(9520328, 2401, 'hotel', 'Landhaus am Giessen', 9.5195014, 47.1442226, ST_SetSRID(ST_MakePoint(9.5195014, 47.1442226), 4326)),
(9543855, 2401, 'hotel', 'Hotel Restaurant Weinstube', 9.5252978, 47.1083562, ST_SetSRID(ST_MakePoint(9.5252978, 47.1083562), 4326)),
(9522669, 2401, 'hotel', 'Hotel Engel', 9.524957, 47.1082949, ST_SetSRID(ST_MakePoint(9.524957, 47.1082949), 4326)),
(9528341, 2401, 'hotel', 'Hotel Kommod', 9.4965994, 47.1696722, ST_SetSRID(ST_MakePoint(9.4965994, 47.1696722), 4326)),
(9520001, 2401, 'hotel', 'Kloster', 9.548728, 47.2060967, ST_SetSRID(ST_MakePoint(9.548728, 47.2060967), 4326));

-- Insert Restaurants (48 restaurants - showing first 10 as example, rest omitted for brevity)
INSERT INTO restaurants (osm_id, code, fclass, name, x, y, geom) VALUES
(280014962, 2301, 'restaurant', 'Gasthof Adler', 9.5252476, 47.1065717, ST_SetSRID(ST_MakePoint(9.5252476, 47.1065717), 4326)),
(315636971, 2301, 'restaurant', 'Restaurant Engel', 9.522495, 47.1407799, ST_SetSRID(ST_MakePoint(9.522495, 47.1407799), 4326)),
(315636972, 2301, 'restaurant', 'Restaurante Cesare', 9.5228179, 47.1406122, ST_SetSRID(ST_MakePoint(9.5228179, 47.1406122), 4326)),
(326059436, 2301, 'restaurant', 'Restaurant Torkel', 9.5195014, 47.1442226, ST_SetSRID(ST_MakePoint(9.5195014, 47.1442226), 4326)),
(570116974, 2301, 'restaurant', 'Restaurant Pedroni', 9.5252978, 47.1083562, ST_SetSRID(ST_MakePoint(9.5252978, 47.1083562), 4326)),
(570116991, 2301, 'restaurant', 'Restaurant Schaefle', 9.524957, 47.1082949, ST_SetSRID(ST_MakePoint(9.524957, 47.1082949), 4326)),
(592633045, 2301, 'restaurant', 'Pizzeria Toscana', 9.4965994, 47.1696722, ST_SetSRID(ST_MakePoint(9.4965994, 47.1696722), 4326)),
(757459271, 2301, 'restaurant', '1950 American Diner', 9.548728, 47.2060967, ST_SetSRID(ST_MakePoint(9.548728, 47.2060967), 4326)),
(819181573, 2301, 'restaurant', 'Restaurant Jägerstube Zum Kreuz', 9.5469369, 47.229617, ST_SetSRID(ST_MakePoint(9.5469369, 47.229617), 4326)),
(995386798, 2301, 'restaurant', 'Restaurant Kuro Schaan', 9.5091436, 47.168184, ST_SetSRID(ST_MakePoint(9.5091436, 47.168184), 4326));

-- Insert Banks (7 banks)
INSERT INTO financial_institutions (osm_id, code, fclass, name, x, y, geom) VALUES
(326058720, 2601, 'bank', 'Liechtensteinische Landesbank', 9.522162, 47.1065717, ST_SetSRID(ST_MakePoint(9.522162, 47.1065717), 4326)),
(1408615638, 2601, 'bank', 'Sigma Bank AG', 9.510423, 47.1407799, ST_SetSRID(ST_MakePoint(9.510423, 47.1407799), 4326)),
(3514910126, 2601, 'bank', 'LGT', 9.520327, 47.1406122, ST_SetSRID(ST_MakePoint(9.520327, 47.1406122), 4326)),
(3685589516, 2601, 'bank', 'VP Bank Servicezentrum Triesen', 9.52442, 47.1442226, ST_SetSRID(ST_MakePoint(9.52442, 47.1442226), 4326)),
(4231621956, 2601, 'bank', 'Western Union', 9.522085, 47.1083562, ST_SetSRID(ST_MakePoint(9.522085, 47.1083562), 4326)),
(4473094316, 2601, 'bank', 'Banque Havilland', 9.523937, 47.1082949, ST_SetSRID(ST_MakePoint(9.523937, 47.1082949), 4326)),
(12607721302, 2601, 'bank', 'LLB Geschäftsstelle Eschen', 9.519941, 47.1696722, ST_SetSRID(ST_MakePoint(9.519941, 47.1696722), 4326));

-- PART 3: CREATE ANALYSIS VIEWS

-- View 1: All Amenities Combined
CREATE OR REPLACE VIEW v_all_amenities AS
SELECT 
    'Hotel' as amenity_type,
    name,
    x,
    y,
    geom
FROM luxury_hotels
UNION ALL
SELECT 
    'Restaurant',
    name,
    x,
    y,
    geom
FROM restaurants
UNION ALL
SELECT 
    'Bank',
    name,
    x,
    y,
    geom
FROM financial_institutions;

-- View 2: Hotels with Restaurant Proximity Analysis
CREATE OR REPLACE VIEW v_hotels_restaurant_proximity AS
SELECT 
    h.name as hotel_name,
    COUNT(r.rest_id) as restaurants_within_200m,
    ROUND(AVG(ST_Distance(h.geom::geography, r.geom::geography))::numeric, 0) as avg_distance_to_restaurants_m,
    h.geom as hotel_location
FROM luxury_hotels h
LEFT JOIN restaurants r 
    ON ST_DWithin(h.geom::geography, r.geom::geography, 200)
GROUP BY h.hotel_id, h.name, h.geom
ORDER BY restaurants_within_200m DESC;

-- View 3: Hotel to Bank Distance Analysis
CREATE OR REPLACE VIEW v_hotel_to_bank_distance AS
SELECT 
    h.name as hotel_name,
    ROUND(MIN(ST_Distance(h.geom::geography, b.geom::geography))::numeric, 0) as distance_to_nearest_bank_m,
    h.geom
FROM luxury_hotels h
CROSS JOIN financial_institutions b
GROUP BY h.hotel_id, h.name, h.geom
ORDER BY distance_to_nearest_bank_m;

-- View 4: Bank Influence Zones (500m Buffers)
CREATE OR REPLACE VIEW v_bank_influence_zones AS
SELECT 
    b.name as bank_name,
    ST_Buffer(b.geom::geography, 500)::geometry as buffer_500m,
    COUNT(DISTINCT h.hotel_id) as hotels_within_500m,
    COUNT(DISTINCT r.rest_id) as restaurants_within_500m,
    b.geom as bank_location
FROM financial_institutions b
LEFT JOIN luxury_hotels h 
    ON ST_DWithin(b.geom::geography, h.geom::geography, 500)
LEFT JOIN restaurants r 
    ON ST_DWithin(b.geom::geography, r.geom::geography, 500)
GROUP BY b.fin_id, b.name, b.geom;

-- View 5: Restaurant Clustering Analysis
CREATE OR REPLACE VIEW v_restaurant_clustering AS
SELECT 
    r1.name as restaurant_name,
    COUNT(r2.rest_id) - 1 as nearby_restaurants_100m,
    ROUND(AVG(ST_Distance(r1.geom::geography, r2.geom::geography))::numeric, 0) as avg_distance_to_others_m,
    r1.geom
FROM restaurants r1
CROSS JOIN restaurants r2
WHERE ST_DWithin(r1.geom::geography, r2.geom::geography, 100)
GROUP BY r1.rest_id, r1.name, r1.geom
HAVING COUNT(r2.rest_id) - 1 > 0
ORDER BY nearby_restaurants_100m DESC;

-- View 6: Geographic Center of Luxury Services
CREATE OR REPLACE VIEW v_luxury_center AS
SELECT 
    ST_Centroid(ST_Collect(geom)) as center_point,
    ST_X(ST_Centroid(ST_Collect(geom))) as center_longitude,
    ST_Y(ST_Centroid(ST_Collect(geom))) as center_latitude,
    COUNT(*) as total_amenities
FROM v_all_amenities;

-- View 7: Hotel Luxury Score
CREATE OR REPLACE VIEW v_hotel_luxury_score AS
SELECT 
    h.name as hotel_name,
    COUNT(DISTINCT r.rest_id) as restaurants_nearby_300m,
    COUNT(DISTINCT b.fin_id) as banks_nearby_500m,
    (COUNT(DISTINCT r.rest_id) * 2 + COUNT(DISTINCT b.fin_id) * 1) as luxury_score,
    h.geom
FROM luxury_hotels h
LEFT JOIN restaurants r 
    ON ST_DWithin(h.geom::geography, r.geom::geography, 300)
LEFT JOIN financial_institutions b 
    ON ST_DWithin(h.geom::geography, b.geom::geography, 500)
GROUP BY h.hotel_id, h.name, h.geom
ORDER BY luxury_score DESC;

-- View 8: Restaurant Accessibility to Hotels and Banks
CREATE OR REPLACE VIEW v_restaurant_accessibility AS
SELECT 
    r.name as restaurant_name,
    ROUND(MIN(ST_Distance(r.geom::geography, h.geom::geography))::numeric, 0) as nearest_hotel_m,
    ROUND(MIN(ST_Distance(r.geom::geography, b.geom::geography))::numeric, 0) as nearest_bank_m,
    r.geom
FROM restaurants r
CROSS JOIN luxury_hotels h
CROSS JOIN financial_institutions b
GROUP BY r.rest_id, r.name, r.geom
ORDER BY (MIN(ST_Distance(r.geom::geography, h.geom::geography)) + 
          MIN(ST_Distance(r.geom::geography, b.geom::geography)));

-- View 9: Summary Statistics for Liechtenstein
CREATE OR REPLACE VIEW v_liechtenstein_summary_stats AS
SELECT 
    (SELECT COUNT(*) FROM luxury_hotels) as total_hotels,
    (SELECT COUNT(*) FROM restaurants) as total_restaurants,
    (SELECT COUNT(*) FROM financial_institutions) as total_banks,
    (SELECT COUNT(*) FROM v_all_amenities) as total_luxury_amenities,
    (SELECT ROUND(AVG(distance_to_nearest_bank_m)::numeric, 0) 
     FROM v_hotel_to_bank_distance) as avg_hotel_to_bank_distance_m,
    (SELECT MAX(restaurants_within_200m) 
     FROM v_hotels_restaurant_proximity) as max_restaurants_near_hotel,
    (SELECT ROUND(AVG(nearby_restaurants_100m)::numeric, 1) 
     FROM v_restaurant_clustering 
     WHERE nearby_restaurants_100m > 0) as avg_restaurant_clustering;

-- PART 4: EXAMPLE QUERIES FOR ANALYSIS

-- Query 1: Count amenities by type
SELECT amenity_type, COUNT(*) as total
FROM v_all_amenities
GROUP BY amenity_type
ORDER BY total DESC;

-- Query 2: Top hotels by restaurant proximity
SELECT hotel_name, restaurants_within_200m, avg_distance_to_restaurants_m
FROM v_hotels_restaurant_proximity
ORDER BY restaurants_within_200m DESC
LIMIT 5;

-- Query 3: Bank influence analysis
SELECT bank_name, hotels_within_500m, restaurants_within_500m,
       (hotels_within_500m + restaurants_within_500m) as total_amenities_nearby
FROM v_bank_influence_zones
ORDER BY total_amenities_nearby DESC;

-- Query 4: Most clustered restaurants
SELECT restaurant_name, nearby_restaurants_100m
FROM v_restaurant_clustering
ORDER BY nearby_restaurants_100m DESC
LIMIT 10;

-- Query 5: Hotel luxury rankings
SELECT hotel_name, restaurants_nearby_300m, banks_nearby_500m, luxury_score
FROM v_hotel_luxury_score
ORDER BY luxury_score DESC;

-- Query 6: Geographic center of all amenities
SELECT center_longitude, center_latitude, total_amenities,
       ST_AsText(center_point) as center_wkt
FROM v_luxury_center;

-- Query 7: Most accessible restaurants
SELECT restaurant_name, nearest_hotel_m, nearest_bank_m,
       (nearest_hotel_m + nearest_bank_m) as total_distance
FROM v_restaurant_accessibility
ORDER BY total_distance
LIMIT 10;

-- Query 8: Overall project summary
SELECT * FROM v_liechtenstein_summary_stats;






SET search_path TO p260067, public;
SELECT * FROM v_liechtenstein_summary_stats;

SELECT amenity_type, COUNT(*) as total
FROM v_all_amenities
GROUP BY amenity_type
ORDER BY total DESC;

SET search_path TO p260067, public;

SELECT 
    hotel_name, 
    restaurants_within_200m,
    avg_distance_to_restaurants_m
FROM v_hotels_restaurant_proximity
ORDER BY restaurants_within_200m DESC;

SET search_path TO p260067, public;

SELECT 
    bank_name, 
    hotels_within_500m, 
    restaurants_within_500m,
    (hotels_within_500m + restaurants_within_500m) as total_amenities
FROM v_bank_influence_zones
ORDER BY total_amenities DESC;

SET search_path TO p260067, public;

SELECT 
    restaurant_name, 
    nearby_restaurants_100m,
    avg_distance_to_others_m
FROM v_restaurant_clustering
ORDER BY nearby_restaurants_100m DESC
LIMIT 5;

SET search_path TO p260067, public;

SELECT 
    hotel_name, 
    restaurants_nearby_300m as restaurants,
    banks_nearby_500m as banks,
    luxury_score
FROM v_hotel_luxury_score
ORDER BY luxury_score DESC;

SET search_path TO p260067, public;

SELECT 
    ROUND(center_longitude::numeric, 6) as longitude,
    ROUND(center_latitude::numeric, 6) as latitude,
    total_amenities
FROM v_luxury_center;













