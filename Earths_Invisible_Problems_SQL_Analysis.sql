CREATE DATABASE earths_invisible_problems;
USE earths_invisible_problems;

SELECT 'water_scarcity' AS Table_Name, COUNT(*) AS Total_Rows FROM water_scarcity
UNION ALL
SELECT 'air_pollution', COUNT(*) FROM air_pollution
UNION ALL
SELECT 'deforestation', COUNT(*) FROM deforestation
UNION ALL
SELECT 'urban_heat', COUNT(*) FROM urban_heat
UNION ALL
SELECT 'water_demand_forecast', COUNT(*) FROM water_demand_forecast;

SELECT ROUND(AVG(Water_Stress_Index), 2) AS Avg_Water_Stress_Index
FROM water_scarcity;
SELECT ROUND(AVG(AQI), 2) AS Avg_AQI
FROM air_pollution;
SELECT COUNT(*) AS Poor_Severe_Records
FROM air_pollution
WHERE Air_Quality_Category IN ('Poor', 'Very Poor', 'Severe');
SELECT ROUND(SUM(Tree_Loss_sqkm), 2) AS Total_Tree_Loss
FROM deforestation;
SELECT ROUND(SUM(Water_Demand_MLD - Water_Supply_MLD), 2) AS Water_Deficit_2030_MLD
FROM water_demand_forecast
WHERE Year = 2030;

SELECT Season, ROUND(AVG(Water_Stress_Index), 2) AS Avg_Water_Stress
FROM water_scarcity
GROUP BY Season
ORDER BY Avg_Water_Stress DESC;

SELECT City, ROUND(AVG(AQI), 2) AS Avg_AQI
FROM air_pollution
GROUP BY City
ORDER BY Avg_AQI DESC
LIMIT 5;

SELECT 
    City,
    ROUND(SUM(Water_Demand_MLD), 1) AS Demand_MLD,
    ROUND(SUM(Water_Supply_MLD), 1) AS Supply_MLD,
    ROUND(SUM(Water_Demand_MLD - Water_Supply_MLD), 1) AS Deficit_MLD
FROM water_demand_forecast
WHERE Year = 2030
GROUP BY City
ORDER BY Deficit_MLD DESC;

SELECT 
    w.City,
    ROUND(AVG(w.Water_Stress_Index), 2) AS Avg_Water_Stress,
    ROUND(AVG(a.AQI), 2) AS Avg_AQI,
    ROUND(AVG(u.Avg_Urban_Temp_C), 2) AS Avg_Temp_C
FROM water_scarcity w
JOIN air_pollution a ON w.City = a.City AND w.Year = a.Year
JOIN urban_heat u ON w.City = u.City AND w.Year = u.Year
GROUP BY w.City
ORDER BY Avg_Water_Stress DESC;



 

