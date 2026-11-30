-----make columne named (flag_last)
SELECT *
FROM (
SELECT
	*,
	ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) as flag_last
		FROM
		bronez.crm_cust_info
		--WHERE  cst_id = 29483
		WHERE cst_id=29483 )t WHERE flag_last!=1
		
		----named 
		DELETE FROM bronez.crm_cust_info
WHERE cst_id IS NULL;
----------find cst_id duplicated or null

		SELECT
	cst_id
		FROM
		bronez.crm_cust_info
		GROUP BY cst_id
		HAVING COUNT(*)>1 OR cst_id IS NULL
		----------------see the cst_id
		SELECT
	*
		FROM
		bronez.crm_cust_info
		WHERE cst_id=29466


		INSERT INTO bronez.crm_cust_info (
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
)
VALUES (
    29466,
    'AW00029466',
    'Lance',
    'Jimenez',
    'M',
    'M',
    '2026-01-27'
);

		---------------delete the cst_id
		DELETE FROM bronez.crm_cust_info
WHERE cst_id =29483 and cst_create_date ='2026-01-27' and cst_gndr IS NULL


------
DELETE FROM bronez.crm_cust_info
WHERE cst_id = 29466
  AND cst_create_date = '2026-01-26'
  
  AND cst_gndr IS NULL

