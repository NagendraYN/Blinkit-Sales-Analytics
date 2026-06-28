use blinkit;

select * from blinkit_data;


select sum(sales) AS TOTAL_SALES from blinkit_data
WHERE ITEM_FAT_CONTENT = 'LOW FAT';

SELECT  CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES  FROM BLINKIT_DATA;

SELECT COUNT(*)  FROM BLINKIT_DATA;

SELECT AVG(RATING) AS AVG_RATING  FROM blinkit_data;






SELECT ITEM_FAT_CONTENT ,CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
 FROM blinkit_data
 WHERE outlet_establishment_year=2020
GROUP BY ITEM_FAT_CONTENT
ORDER BY TOTAL_SALES DESC;


SELECT  ITEM_TYPE ,CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
FROM blinkit_data
GROUP BY ITEM_TYPE
ORDER BY TOTAL_SALES DESC
LIMIT 5;


SELECT  ITEM_FAT_CONTENT,OUTLET_SIZE ,CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
FROM blinkit_data
GROUP BY ITEM_FAT_CONTENT,OUTLET_SIZE
ORDER BY TOTAL_SALES DESC;
 
 
 SELECT outlet_establishment_year,
                          CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
FROM blinkit_data
GROUP BY outlet_establishment_year
ORDER BY TOTAL_SALES DESC;


SELECT * FROM blinkit_data;


SELECT outlet_location_type ,
                          CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
FROM blinkit_data
GROUP BY outlet_location_type
ORDER BY TOTAL_SALES DESC;



SELECT outlet_type ,
                          CAST(SUM(SALES)AS DECIMAL (10,2)) AS TOTAL_SALES,
                         CAST(AVG(SALES) AS DECIMAL (10,2)) AS AVG_SALES,
                         CAST(COUNT(*) AS DECIMAL (10,2)) AS N0_OF_ITEMS,
                         CAST(AVG(RATING) AS DECIMAL(10,2)) AS AVG_RATING 
FROM blinkit_data
GROUP BY outlet_type
ORDER BY TOTAL_SALES DESC;







