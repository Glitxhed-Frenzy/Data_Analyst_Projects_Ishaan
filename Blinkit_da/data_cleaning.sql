SELECT * FROM blinkit_grocery

UPDATE blinkit_grocery
SET item_fat_content = 
CASE
	WHEN item_fat_content IN ('LF','low fat') THEN 'Low Fat'
	WHEN item_fat_content = 'reg' THEN 'Regular'
	ELSE item_fat_content
END

SELECT DISTINCT(item_fat_content) FROM blinkit_grocery


