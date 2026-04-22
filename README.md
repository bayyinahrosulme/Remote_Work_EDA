# Remote Work & Productivity — Exploratory Data Analysis

## Overview
Companies like Amazon, JPMorgan, and Dell are mandating return-to-office 
policies citing productivity concerns. This project uses real workforce 
data to examine whether remote work actually hurts productivity — or 
whether that assumption is unsupported by the data.

## Business Problem
Does remote work hurt productivity, or is that assumption wrong? This 
analysis is designed for HR teams, people analytics professionals, and 
executives making data-driven RTO decisions.

## Dataset
- **Source:** Kaggle — Remote Work & Mental Health by waqi786
- **Size:** 5,000 rows, 20 columns
- **Key Columns:** employee_id, work_location, productivity_score, 
stress_level, hours_worked_per_week, job_role, work_life_balance_rating, 
years_of_experience

## Tools Used
| Excel | Data cleaning, pivot tables, and initial exploration |
| PostgreSQL | SQL queries to answer business questions |
| Tableau Public | Interactive dashboard and data visualization |

## Process
- **Phase 1 — Excel:** Cleaned 5,000 rows, handled nulls and duplicates, 
standardized text fields, created helper columns for numeric analysis, 
built 3 pivot tables and charts, and documented initial observations.
- **Phase 2 — SQL:** Wrote 5 queries in PostgreSQL to answer business 
questions around productivity, stress, hours worked, and experience levels 
across work locations.
- **Phase 3 — Tableau:** Built an interactive dashboard with a bar chart, 
heatmap, and scatter plot to visualize key findings.

## Key Findings
1. Remote workers show the steepest average productivity decline (-0.047) 
compared to hybrid (-0.027) and onsite (-0.018) — however all three groups 
show a decline, suggesting this is a workforce-wide trend rather than a 
remote-specific issue.
2. Stress levels are nearly identical across all work settings (Remote: 
2.025, Hybrid: 2.011, Onsite: 1.988), challenging the assumption that 
remote work drives significantly higher stress.
3. Remote employees work an average of 39.45 hours per week compared to 
39.82 for onsite workers — a difference of less than 30 minutes, 
contradicting the narrative that remote workers log fewer hours.

## Dashboard
https://public.tableau.com/views/RemoteWorkandProductivityEDA/RemoteWorkEDADashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link

## Files in this Repository
| Remote_Work_EDA_Phase1.xlsx | Cleaned Excel workbook with pivot tables, charts, and observations |
| Project1_SQL_Queries.sql | All 5 SQL queries with comments |emote_Work_EDA
