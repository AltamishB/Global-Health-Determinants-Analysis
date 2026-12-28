-- First set of queries

SELECT DISTINCT period_year 
FROM female_welfare 
WHERE maternal_mortality_ratio IS NOT NULL;

SELECT DISTINCT period_year 
FROM female_welfare 
WHERE non_partner_violence_pct IS NOT NULL;

SELECT DISTINCT period_year 
FROM female_welfare 
WHERE partner_violence_pct IS NOT NULL;

SELECT DISTINCT period_year 
FROM female_welfare 
WHERE health_professional_pct IS NOT NULL;

SELECT DISTINCT period_year 
FROM female_welfare 
WHERE adolescent_birth_rate IS NOT NULL;

-- Query 2

SELECT iso3, maternal_mortality_ratio 
FROM female_welfare
WHERE period_year = 2023
ORDER BY maternal_mortality_ratio DESC limit 10;

SELECT iso3, maternal_mortality_ratio 
FROM female_welfare
WHERE period_year = 2023
ORDER BY maternal_mortality_ratio ASC limit 10;

-- Query 3

SELECT iso3, avg_mmr
FROM (
	SELECT iso3, 
		   avg(health_professional_pct) AS avg_hpp, 
           avg(maternal_mortality_ratio) AS avg_mmr
	FROM female_welfare
	GROUP BY iso3
) AS avgs_per_country
WHERE avg_hpp >= 90
ORDER BY avg_mmr ASC limit 10;

SELECT iso3, avg_mmr
FROM (
	SELECT iso3, 
		   avg(health_professional_pct) AS avg_hpp, 
           avg(maternal_mortality_ratio) AS avg_mmr
	FROM female_welfare
	GROUP BY iso3
) AS avgs_per_country
WHERE avg_hpp < 90
ORDER BY avg_mmr ASC limit 10;

-- Query 4

SELECT
    partner_violence_pct IS NULL AS pvp_missing,
    count(*) AS rowcount,
    avg(maternal_mortality_ratio) AS avg_mmr
FROM female_welfare
WHERE period_year = 2023
GROUP BY partner_violence_pct IS NULL;

-- Query 5

SELECT iso3, period_year as year, adolescent_birth_rate as abr, maternal_mortality_ratio as mmr,
       RANK() OVER (PARTITION BY period_year ORDER BY adolescent_birth_rate ASC) AS abr_rank,
       RANK() OVER (PARTITION BY period_year ORDER BY maternal_mortality_ratio ASC) AS mmr_rank
FROM female_welfare
WHERE adolescent_birth_rate IS NOT NULL AND 
	  maternal_mortality_ratio IS NOT NULL;