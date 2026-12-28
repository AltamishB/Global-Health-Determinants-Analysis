# Exploring Determinants of Population Health Across the World

- Myself and three other colleagues wanted to uncover any relationships and trends in global population health metrics
- We joined over 45 public datasets from the World Health Organization and World Bank
- All data was funneled into one of four themed datasets: **nutrition**, **environmental conditions**, **health economics**, and **women's health equity**
- We stored these datasets on a MariaDB server, wrote and executed SQL queries using a Python connector, visualized the results of queries using Python, and synthesized findings into a presentation and report for non-technical audiences

My work in this project was focused on exploring aspects of women's health equity. The work I did is summarized below

## Key Findings

- an **increase** in a population’s _anemia prevalence in pregnant women_ is associated with an **increase** in _maternal mortality ratio_

![Visualization of finding one](images/finding-1.png)

- an **increase** in a population’s _undernourishment prevalence_ is associated with an **increase** in _maternal mortality ratio_

![Visualization of finding two](images/finding-2.png)

- an **increase** in a population’s _alcohol consumption per capita_ is associated with an **decrease** in _maternal mortality ratio_

![Visualization of finding three](images/finding-3.png)

## Tools

Python, pandas, matplotlib

## Sample SQL Query Template for Using Different Datasets

To answer the questions that required data from several of the themed datasets, I wrote queries that followed this kind of template:

```sql
SELECT
    w.iso3,
    n.country_name,
    w.period_year,
    w.maternal_mortality_ratio,
    n.[nutrition indicator]
FROM women_equity AS w
INNER JOIN nutrition AS n
    ON w.iso3 = n.iso3
    AND w.period_year = n.period_year
WHERE w.maternal_mortality_ratio IS NOT NULL
    AND n.[nutrition indicator] IS NOT NULL
    AND n.[nutrition indicator] <> '..'
ORDER BY w.maternal_mortality_ratio DESC;
```

## License

Code is released under the MIT License. Data and indicator metadata come from the World Health Organization and remain subject to WHO's terms.

All of my data was collected from the WHO's Global Health Observatory at https://www.who.int/data/gho/data/indicators. Data from the WHO can be used for not-for-profit research analysis so long as proper credit is attributed to them. 
