CREATE TABLE IF NOT EXISTS female_welfare (
	iso3                      CHAR(3)       NOT NULL,
    period_year               SMALLINT      NOT NULL,
    maternal_mortality_ratio  DECIMAL(8,3)  NULL,
    mmr_lower                 DECIMAL(8,3)  NULL,
    mmr_upper                 DECIMAL(8,3)  NULL,
    non_partner_violence_pct  DECIMAL(5,1)  NULL,
    npvp_lower                DECIMAL(5,1)  NULL,
    npvp_upper                DECIMAL(5,1)  NULL,
    partner_violence_pct      DECIMAL(5,1)  NULL,
    pvp_lower                 DECIMAL(5,1)  NULL,
    pvp_upper                 DECIMAL(5,1)  NULL,
    health_professional_pct   DECIMAL(5,1)  NULL,
    adolescent_birth_rate     DECIMAL(8,2)  NULL,
    PRIMARY KEY (iso3, period_year)
) ENGINE = InnoDB;