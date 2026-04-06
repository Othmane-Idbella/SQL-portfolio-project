/*
Covid 19 Data Exploration 

Skills used: Joins, CTE's, Temp Tables, Windows Functions, Aggregate Functions, Creating Views, Converting Data Types

*/

Select *
From CovidDeaths
Where continent is not null 
order by 3,4

--Select data that we are going to be starting with

SELECT location, date, total_cases, new_cases, total_deaths, population
FROM CovidDeaths
WHERE continent IS NOT NULL
ORDER BY 1,2

-- Total Cases vs Total Deaths
-- Shows likelihood of dying if you contract covid in your country

SELECT location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 AS DeathPercentage
FROM CovidDeaths
WHERE location LIKE 'United Kingdom'
AND continent IS NOT NULL
ORDER BY 1,2

-- Total Cases vs Population
-- Shows what percentage of population infected with Covid

SELECT location, date, total_cases, population, (total_cases/population)*100 AS PercentageInfectedPopulation
FROM CovidDeaths
ORDER BY 1,2

-- Countries with Highest Infection Rate compared to Population

SELECT location, population, MAX(total_cases) AS HighestInfectionCount, MAX(total_cases/population)*100 AS PercentageInfectedPopulation
FROM CovidDeaths
GROUP BY location, population
ORDER BY PercentageInfectedPopulation DESC

-- Countries with Highest Death Count per Population

SELECT location, population, MAX(total_deaths) AS HighestDeathCount, MAX( total_deaths/population)*100 AS HighestDeathPercent
FROM CovidDeaths
GROUP BY location, population
ORDER BY  HighestDeathPercent DESC

-- BREAKING THINGS DOWN BY CONTINENT

-- Showing contintents with the highest death count per population

SELECT continent, MAX(total_deaths) AS HighestDeathCount
FROM CovidDeaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY HighestDeathCount DESC

-- GLOBAL NUMBERS
-- Showing global death percentage of the global covid cases

SELECT SUM(new_cases) AS Total_cases, SUM(CAST(new_deaths AS int)) AS total_deaths, SUM(CAST(new_deaths AS int))/SUM(new_cases)*100 AS death_percentage
FROM CovidDeaths

-- Total Population vs Vaccinations
-- Shows Percentage of Population that has recieved at least one Covid Vaccine

SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER(PARTITION BY dea.location ORDER BY dea.date) AS vaccinated_people
FROM CovidDeaths AS dea
JOIN CovidVaccinations AS vac
  ON dea.location = vac.location  
  AND dea.date =vac.date
 
 -- Using CTE to perform Calculation on Partition By in previous query

WITH VacPeop AS (
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER(PARTITION BY dea.location ORDER BY dea.date) AS vaccinated_people
FROM CovidDeaths AS dea
JOIN CovidVaccinations AS vac
  ON dea.location = vac.location  
  AND dea.date =vac.date)

SELECT continent, location, date, population, new_vaccinations, (vaccinated_people/population)*100 AS VaccinatedPeoplePercent
FROM VacPeop

-- Using Temp Table to perform Calculation on Partition By in previous query

DROP TABLE IF EXISTS #PercentPopulationVaccinated
CREATE TABLE #PercentPopulationVaccinated
(
continent NVARCHAR(255),
location NVARCHAR(255),
date DATETIME,
population NUMERIC,
New_vaccinations NUMERIC,
vaccinated_people NUMERIC
)

INSERT INTO #PercentPopulationVaccinated
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER(PARTITION BY dea.location ORDER BY dea.date) AS vaccinated_people
FROM CovidDeaths AS dea
JOIN CovidVaccinations AS vac
  ON dea.location = vac.location  
  AND dea.date =vac.date



Select *, ROUND((vaccinated_people/population)*100,3) AS VaccinatedPeoplePercent
From #PercentPopulationVaccinated

-- Creating View to store our data

CREATE VIEW PercentPopulationVaccinated AS 
SELECT dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER(PARTITION BY dea.location ORDER BY dea.date) AS vaccinated_people
FROM CovidDeaths AS dea
JOIN CovidVaccinations AS vac
  ON dea.location = vac.location  
  AND dea.date =vac.date

  





