# liechtenstein-luxury-landscape
Spatial Databases Project - Analyzing luxury amenity distribution in Liechtenstein using PostgreSQL, PostGIS, and QGIS

# Liechtenstein's Luxury Landscape

**Spatial Analysis of Wealth Distribution in Europe's Alpine Microstate**

## 📊 Project Overview

This project analyzes the spatial distribution of luxury amenities across Liechtenstein using advanced geospatial database technologies. By examining the locations of hotels, restaurants, and financial institutions, this analysis reveals patterns in wealth distribution and service accessibility in one of the world's smallest and wealthiest countries.

**Course:** CS621 - Spatial Databases  
**Student ID:** p260067  
**Institution:** Maynooth University  
**Date:** January 2026

---

## 🎯 Research Questions

1. How are luxury amenities spatially distributed across Liechtenstein?
2. Which hotels have the best access to dining and financial services?
3. What are the service coverage areas of financial institutions?
4. Do restaurants cluster in specific geographic areas?
5. Where is the geographic center of Liechtenstein's luxury infrastructure?

---

## 📈 Dataset

**Source:** OpenStreetMap via GeoFabrik  
**Region:** Liechtenstein  
**Data Points:** 80 luxury amenities

| Category | Count |
|----------|-------|
| Hotels | 8 |
| Restaurants | 58 |
| Banks | 14 |
| **Total** | **80** |

**Data Format:** Shapefiles (.shp) converted to PostgreSQL/PostGIS tables  
**Coordinate System:** EPSG:4326 (WGS 84)

---

## 🛠️ Technologies Used

- **PostgreSQL 16** - Relational database management
- **PostGIS 3.4** - Spatial database extension
- **QGIS 3.34** - Geographic information system for visualization
- **OpenStreetMap** - Geographic data source

---

## 🔍 Spatial Analyses Performed

### 1. Proximity Analysis
**Query:** `v_hotels_restaurant_proximity`  
**Method:** ST_DWithin(geometry::geography, 200m)  
**Finding:** Top hotel has 11 restaurants within 200-meter walking distance

### 2. Distance Calculations
**Query:** `v_hotel_to_bank_distance`  
**Method:** ST_Distance(geography, geography)  
**Finding:** Average hotel-to-bank distance is 910 meters

### 3. Buffer Zone Analysis
**Query:** `v_bank_influence_zones`  
**Method:** ST_Buffer(geography, 500m)  
**Finding:** 500-meter service areas around banks provide comprehensive coverage

### 4. Restaurant Clustering
**Query:** `v_restaurant_clustering`  
**Method:** Spatial self-join with ST_DWithin(100m)  
**Finding:** Average of 2.2 restaurants within 100 meters of each other

### 5. Geographic Center
**Query:** `v_luxury_center`  
**Method:** ST_Centroid(ST_Collect(geometries))  
**Finding:** Luxury center point located in main urban district

### 6. Luxury Score Ranking
**Query:** `v_hotel_luxury_score`  
**Method:** Composite scoring (Restaurants × 2) + (Banks × 1)  
**Finding:** Top-ranked hotel scored 35 points

---

## 📊 Key Findings

✅ **Restaurant Clustering:** Strong clustering pattern in urban centers creates defined dining districts  
✅ **Financial Access:** Hotels average 910m from nearest bank, ensuring reasonable accessibility  
✅ **Service Coverage:** Bank buffer zones overlap, providing comprehensive financial service access  
✅ **Wealth Correlation:** Luxury amenity concentration strongly correlates with financial institution distribution  
✅ **Premium Positioning:** Top-ranked hotels demonstrate superior amenity accessibility

---

## 🗂️ Database Schema

### Tables

**1. luxury_hotels**
```sql
- hotel_id (SERIAL PRIMARY KEY)
- osm_id (BIGINT)
- code (INTEGER)
- fclass (VARCHAR)
- name (VARCHAR)
- x, y (NUMERIC) - coordinates
- geom (GEOMETRY Point, 4326)
```

**2. restaurants**
```sql
- rest_id (SERIAL PRIMARY KEY)
- osm_id (BIGINT)
- code (INTEGER)
- fclass (VARCHAR)
- name (VARCHAR)
- x, y (NUMERIC) - coordinates
- geom (GEOMETRY Point, 4326)
```

**3. financial_institutions**
```sql
- fin_id (SERIAL PRIMARY KEY)
- osm_id (BIGINT)
- code (INTEGER)
- fclass (VARCHAR)
- name (VARCHAR)
- x, y (NUMERIC) - coordinates
- geom (GEOMETRY Point, 4326)
```

### Views (9 analytical views created)
- v_all_amenities
- v_hotels_restaurant_proximity
- v_hotel_to_bank_distance
- v_bank_influence_zones
- v_restaurant_clustering
- v_luxury_center
- v_hotel_luxury_score
- v_restaurant_accessibility
- v_liechtenstein_summary_stats

---

## 🎨 Visualization

**QGIS Styling:**
- 🔴 **Red Stars** - Hotels
- 🟠 **Orange Circles** - Restaurants
- 🟢 **Green Diamonds** - Financial Institutions
- 🔵 **Blue Transparent Circles** - 500m bank service zones
- 🟡 **Yellow Star** - Geographic luxury center

**Map Outputs:**
1. Overall amenity distribution map
2. Restaurant density heatmap
3. Bank buffer zone coverage map
4. Hotel luxury score choropleth

---

## 💼 Practical Applications

### Business Intelligence
- Hotel site selection and valuation
- Competitive positioning analysis
- Market opportunity identification

### Urban Planning
- Service gap identification
- Zoning optimization
- Infrastructure planning

### Tourism Development
- High-amenity zone marketing
- Visitor experience enhancement
- Tourism strategy development

---

## 📁 Repository Contents

```
📦 liechtenstein-luxury-landscape
├── 📄 README.md (this file)
├── 📄 Liechtenstein_Project_Complete.sql (complete database implementation)
├── 📂 screenshots/ (QGIS visualizations - optional)
│   ├── overall_map.png
│   ├── heatmap.png
│   └── buffer_zones.png
└── 📄 LICENSE (optional)
```

---

## 🚀 How to Run This Project

### Prerequisites
- PostgreSQL 16+ with PostGIS extension
- QGIS 3.34+
- Database credentials with create table permissions

### Setup Instructions

1. **Create Database Schema**
```bash
psql -U your_username -d your_database
```

2. **Set Search Path**
```sql
SET search_path TO your_schema, public;
```

3. **Run SQL Script**
```bash
psql -U your_username -d your_database -f Liechtenstein_Project_Complete.sql
```

4. **Verify Installation**
```sql
SELECT * FROM v_liechtenstein_summary_stats;
```

5. **Connect QGIS**
- Layer → Add Layer → Add PostGIS Layers
- Configure connection to your PostgreSQL database
- Load tables and views

---

## 📚 PostGIS Functions Used

| Function | Purpose |
|----------|---------|
| `ST_Distance()` | Calculate distances between geometries |
| `ST_DWithin()` | Find geometries within specified distance |
| `ST_Buffer()` | Create buffer zones around geometries |
| `ST_Centroid()` | Calculate center point of geometries |
| `ST_Collect()` | Aggregate multiple geometries |
| `ST_SetSRID()` | Set spatial reference system |
| `ST_MakePoint()` | Create point geometries |
| `Geography cast` | Enable accurate distance calculations |

---

## 📊 Sample Queries

### Find Restaurants Near a Hotel
```sql
SELECT h.name as hotel, r.name as restaurant,
       ROUND(ST_Distance(h.geom::geography, r.geom::geography)::numeric, 0) as distance_m
FROM luxury_hotels h
CROSS JOIN restaurants r
WHERE ST_DWithin(h.geom::geography, r.geom::geography, 200)
ORDER BY h.name, distance_m;
```

### Calculate Service Coverage
```sql
SELECT b.name as bank,
       COUNT(DISTINCT h.hotel_id) as hotels_in_range,
       COUNT(DISTINCT r.rest_id) as restaurants_in_range
FROM financial_institutions b
LEFT JOIN luxury_hotels h ON ST_DWithin(b.geom::geography, h.geom::geography, 500)
LEFT JOIN restaurants r ON ST_DWithin(b.geom::geography, r.geom::geography, 500)
GROUP BY b.name;
```

---

## 🎓 Learning Outcomes

This project demonstrates:
- ✅ Spatial database design and implementation
- ✅ Advanced PostGIS spatial analysis techniques
- ✅ Geographic data visualization using QGIS
- ✅ Real-world problem solving with spatial data
- ✅ Professional GIS project documentation

---

## 📖 Data Sources

**Primary Data:**
- OpenStreetMap Contributors (2026)
- GeoFabrik Liechtenstein Extract
- URL: https://download.geofabrik.de/europe/liechtenstein.html
- License: Open Database License (ODbL)

---

## 📧 Contact

**Student ID:** p260067  
**Course:** CS621 - Spatial Databases  
**Institution:** Maynooth University

---

## 📄 License

This project is submitted as academic coursework for CS621 Spatial Databases.  
Data sourced from OpenStreetMap under ODbL license.

---

## 🙏 Acknowledgments

- OpenStreetMap contributors for geographic data
- GeoFabrik for data hosting and distribution
- PostGIS development team
- QGIS community

---

**⭐ If you found this project interesting, please star this repository!**

---

*Last Updated: January 2026*
