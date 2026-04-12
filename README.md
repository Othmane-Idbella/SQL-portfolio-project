# COVID-19 Data Exploration (SQL)

## Project Overview
This project performs a deep dive into global COVID-19 data, analyzing key metrics such as infection rates, death percentages, and vaccination progress. The analysis utilizes various advanced SQL techniques to transform raw datasets into meaningful insights regarding the pandemic's impact across different geographic scales.

## Datasets
The project utilizes two primary datasets:
* **CovidDeaths**: Contains records of population, daily cases, and total deaths.
* **CovidVaccinations**: Contains data regarding daily and cumulative vaccination rollouts.

## SQL Skills Demonstrated
* **Joins**: Merging tables based on location and date to correlate deaths and vaccinations.
* **CTEs & Temp Tables**: Managing complex calculations and partitioning data for cleaner execution.
* **Window Functions**: Implementing `SUM(OVER PARTITION BY)` to track rolling totals of vaccinated populations.
* **Aggregate Functions**: Using `MAX`, `SUM`, and `GROUP BY` to identify global and continental trends.
* **Data Transformation**: Handling data types with `CAST` and using `ROUND` for precise percentage reporting.
* **Views**: Storing queries as Views to provide a foundation for future data visualizations.

## Key Insights
* **Death Probability**: Calculated the likelihood of mortality for those contracting COVID-19 in specific regions, such as the United Kingdom.
* **Infection Density**: Ranked countries by the highest infection rates relative to their total population.
* **Continental Trends**: Identified which continents recorded the highest death counts per capita.
* **Global Vaccination Progress**: Analyzed the percentage of populations that received at least one vaccine dose using a rolling cumulative count.

## How to Run
1.  **Environment**: Ensure you have access to a SQL environment (e.g., MS SQL Server, PostgreSQL, or MySQL).
2.  **Import Data**: Load your `CovidDeaths` and `CovidVaccinations` CSV files into your database.
3.  **Execute Script**: Run the provided `.sql` file to generate the analysis and create the project views.

## Author
* **Your Name** - [Link to Portfolio/LinkedIn]
