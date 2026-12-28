# Data Dictionary: Women’s and Maternal Health Indicators

Metadata for seven health indicators, condensed from World Health Organization (WHO) indicator descriptions.

## Contents

| Indicator | Unit | Topic |
|---|---|---|
| [Non-partner sexual violence](#non-partner-sexual-violence) | % | Risk factors |
| [Intimate partner violence](#intimate-partner-violence) | % | Risk factors |
| [Births attended by skilled health personnel](#births-attended-by-skilled-health-personnel) | % | Health service coverage |
| [Adolescent birth rate](#adolescent-birth-rate) | Per 1,000 females | Demographics and socio-economics |
| [Institutional births](#institutional-births) | % | Health service coverage |
| [Family planning satisfied with modern methods](#family-planning-satisfied-with-modern-methods) | % | Health service coverage |
| [Maternal mortality ratio](#maternal-mortality-ratio) | Per 100,000 live births | Mortality and burden of disease |

---

## Non-partner sexual violence

**Names used in workflow:** `non_partner_violence_pct` (value), `npvp_lower` (lower bound), `npvp_upper` (upper bound)

**Definition:** Percentage of women in a given population who have ever experienced sexual violence by someone other than a partner.

| Field | Details |
|---|---|
| Why it matters | Shows the level of exposure to this violence in a population |
| Disaggregation | Age, administrative region |
| Preferred source | Household surveys |
| Other sources | Specific population surveys |
| Collection / release | Every 5 years / annual |

**Estimation:** Regional lifetime rates are modelled from pooled population-based studies, controlling for differences in study design. Results are weighted by population size and age distribution.

**Limitations:** Violence is seriously underreported in clinic and surveillance data, so population-based surveys are preferred.

## Intimate partner violence

**Names used in workflow:** `partner_violence_pct` (value), `pvp_lower` (lower bound), `pvp_upper` (upper bound)

**Definition:** Percentage of ever-partnered women aged 15+ subjected to physical and/or sexual violence by a current or former intimate partner:

- in their lifetime (since age 15)
- in the 12 months before the survey (SDG 5.2.1)

| Field | Details |
|---|---|
| Why it matters | Estimates exposure to partner violence nationally, regionally and globally |
| Disaggregation | Age |
| Preferred source | Household surveys |
| Other sources | Specific population surveys |
| Collection / release | Annual / database updated annually, new estimates every 2–3 years |

**Estimation:** A five-level Bayesian hierarchical model pools population-based studies, controlling for differences in definitions and survey design. Results are weighted by population size and age. National estimates are not published for countries without eligible survey data.

**Limitations:**
- Psychological violence is excluded because there is no agreed standard measure.
- Data for women over 49 are sparse.
- Violence is underreported, particularly in clinic and service data.

## Births attended by skilled health professional

**Definition:** Percentage of live births attended by skilled health personnel, generally doctors, nurses or midwives, trained and regulated to national and international standards.

**Names used in workflow:** `health_professional_pct`

| Field | Details |
|---|---|
| Why it matters | Skilled care at birth reduces maternal and newborn deaths and illness |
| Preferred source | Household surveys (DHS, MICS, RHS) |
| Other sources | Facility reporting systems |
| Collection / release | Annual / annual (surveys run every 3–5 years) |

**Estimation:** UNICEF and WHO review country data. Regional and global figures are weighted by number of births, using Bayesian time series estimates.

**Limitations:**
- Does not measure quality or availability of care.
- Job titles and training standards differ between countries.
- Survey respondents may not know the attendant’s credentials.

## Adolescent birth rate

**Definition:** Annual number of births to females aged 10–14 or 15–19 per 1,000 females in that age group.

**Names used in workflow:** `adolescent_birth_rate`

| Field | Details |
|---|---|
| Why it matters | Early childbearing raises health risks and limits social and economic opportunity |
| Disaggregation | Ages 10–14 and 15–19 |
| Preferred source | Civil registration with complete coverage |
| Other sources | Population censuses, household surveys |
| Release | Annual |

**Estimation:** Uses civil registration, survey or census data. Global and regional figures come from the UN [World Population Prospects 2024](https://population.un.org/wpp/).

**Limitations:** Calculation differs by data source, and some census-based rates are adjusted for under-registration.

## Maternal mortality ratio

**Names used in workflow:** `maternal_mortality_ratio` (value), `mmr_lower` (lower bound), `mmr_upper` (upper bound)

**Definition:** Maternal deaths per 100,000 live births in the same period. A maternal death is one during pregnancy, childbirth or within 42 days of termination of pregnancy, from a cause related to or aggravated by the pregnancy or its management. Accidental or incidental causes are excluded.

| Field | Details |
|---|---|
| Why it matters | Captures the risk of death from a maternal cause |
| Disaggregation | National, regional, global |
| Preferred source | Civil registration with medical certification of cause of death |
| Other sources | Household surveys, censuses, sample registration, special studies |
| Collection / release | Continuous / every 3–5 years |
| ICD-10 codes | O00–O96, O98, O99, A34 |

**Estimation:** The UN Maternal Mortality Estimation Inter-Agency Group uses a Bayesian model (BMat). Covariates are GDP per capita (PPP), general fertility rate and skilled birth attendance.

**Limitations:**
- Maternal deaths are often underreported or misclassified.
- Survey estimates can have wide confidence intervals.
- The sisterhood survey method measures pregnancy-related deaths from any cause.

## Births in a health facility

**Definition:** Percentage of live births delivered in a health facility. The recall period is generally 2 years (MICS), 2–5 years (DHS) or 1 year (administrative data).

| Field | Details |
|---|---|
| Why it matters | Facility births allow obstetric complications to be managed |
| Preferred source | Household and population-based surveys, government statistics |
| Other sources | Routine facility information systems |
| Collection / release | Annual / annual (surveys run every 3–5 years) |

**Estimation:** WHO collects and verifies national survey, facility and registry data. No regional or global estimates are currently available.

**Limitations:** Does not measure quality, availability or accessibility of care.

_NOTE: This variable was excluded from final analysis due to inconsistent coverage._

## Family planning satisfied with modern methods

**Definition:** Among women aged 15–49 who want no more children or want to postpone the next one, the percentage currently using a modern contraceptive method.

| Field | Details |
|---|---|
| Why it matters | Measures coverage of family planning services |
| Disaggregation | Age, marital status, socio-economic status, urban/rural |
| Preferred source | Population-based surveys |
| Collection | Every 3–5 years |

*Modern methods* include sterilization, IUDs, implants, injectables, pills, condoms, vaginal barrier methods, lactational amenorrhea and emergency contraception. Rhythm and withdrawal are considered traditional.

**Interpretation:** 75% or more is generally considered high, and 50% or less very low.

**Estimation:** The UN Population Division uses a Bayesian hierarchical model. Modelled country estimates are intended for analysis and regional aggregates, not for country-level SDG trend reporting.

_NOTE: This variable was excluded from final analysis due to inconsistent coverage._

---

## Source

This data was collected from the WHO's Global Health Observatory at https://www.who.int/data/gho/data/indicators. Data from the WHO can be used for not-for-profit research analysis so long as proper credit is attributed to them. 