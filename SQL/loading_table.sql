USE student;

LOAD DATA LOCAL INFILE "/Users/Altamish/Documents/DATA-604/Project/Individual Milestone/female_welfare_clean.csv"
INTO TABLE female_welfare
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(iso3, period_year,
 @mmr, @mmr_low, @mmr_up,
 @npv, @npv_low, @npv_up,
 @pv, @pv_low, @pv_up,
 @health, @adol)
SET
maternal_mortality_ratio = NULLIF(@mmr, ''),
 mmr_lower                = NULLIF(@mmr_low, ''),
 mmr_upper                = NULLIF(@mmr_up, ''),
 non_partner_violence_pct = NULLIF(@npv, ''),
 npvp_lower               = NULLIF(@npv_low, ''),
 npvp_upper               = NULLIF(@npv_up, ''),
 partner_violence_pct     = NULLIF(@pv, ''),
 pvp_lower                = NULLIF(@pv_low, ''),
 pvp_upper                = NULLIF(@pv_up, ''),
 health_professional_pct  = NULLIF(@health, ''),
 adolescent_birth_rate    = NULLIF(@adol, '');
 