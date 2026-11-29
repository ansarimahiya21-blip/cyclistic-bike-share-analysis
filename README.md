# Cyclistic Bike-Share Analysis

## Project Overview

This project looks at how **casual riders** and **annual members** use Cyclistic’s bike-share service. I worked with trip data from **January 2024 to December 2025**, using SQL in BigQuery to check, clean, combine, and analyze the data. I then used Tableau to turn the results into a dashboard.

The work is based on the Cyclistic case study from the **Google Data Analytics Professional Certificate**. The goal is to identify differences in rider behavior and use those insights to recommend marketing strategies that could convert casual riders into annual members. The data preparation decisions, SQL queries, analysis, and visualizations in this repository represent my own project work.

## Business task

Cyclistic’s marketing team wants to increase annual memberships. The business task is to understand how casual riders and annual members use Cyclistic bikes differently, then use those differences to develop data-informed recommendations for converting casual riders into annual members.

**Primary question:** How do annual members and casual riders use Cyclistic bikes differently?

The analysis explores:

- Ride volume by rider type
- Ride duration by rider type
- Riding patterns by day of week and hour
- Monthly and seasonal riding trends
- Weekday versus weekend trends
- Bike-type preferences by rider type
- Station usage

## Data source

The project uses the publicly available **Divvy trip data** published by Motivate International Inc. The data is used in the Google case study to represent Cyclistic's historical trip records.

- **Source:** [Divvy System Data](https://divvybikes.com/system-data)
- **Period analyzed:** January 2024 – December 2025
- **Data format:** Monthly trip-data files
- **Data contents:** Trip identifiers, bike type, rider type, ride start and end timestamps, and start/end station information, including station names, IDs, and coordinates where available.
- **License:** The source data is made available under the [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement).

The source files are not included in this repository because of their size. Please obtain the original data from the official source.

## Tools and technologies

| Tool | Purpose |
|---|---|
| Google BigQuery | Loading, validating, cleaning, consolidating, and querying the trip data |
| SQL | Data integrity checks, data preparation, transformations, and analysis |
| Tableau | Building the visualizations and interactive dashboard |
| Microsoft PowerPoint | Presenting business insights and communicating marketing recommendations |
| GitHub | Version control and documentation of the project |

## Data selection

I selected January 2024 to December 2025 because it provides recent data across two complete years, capturing seasonal variations in riding behaviour and allowing for year-on-year comparisons. I excluded 2026 data to avoid the bias that could arise from analysing an incomplete year.

## Data preparation and processing

The source data was released as 24 monthly files. I loaded them into BigQuery, checked their quality, prepared cleaned monthly tables, and combined those tables into one analysis-ready dataset. I kept the validation and cleaning work separate from the exploratory and business-focused analysis so each stage is easier to follow in the repository.

### 1. Data integrity checks

Before cleaning and analysis, I used SQL to investigate the structure and reliability of the monthly data. Checks included:

- Missing start and end timestamps
- String consistency for categorical fields – bike type and rider type
- Duplicate `ride_id` values
- Records whose start date did not match the month of the source file
- Rides with an end timestamp earlier than or equal to the start timestamp
- Unusually long rides, including rides lasting 24 hours or more
- Missing start and end station meta-data
- Station IDs associated with more than one station name

These checks helped identify source-file data inconsistencies that needed to be considered during preparation.

### 2. Month-boundary handling

Some monthly source files contained rides whose `started_at` date belonged to a different month. Rather than relying only on the source filename, I assigned rides according to their **start date**.

For each month, I checked the current month's source table and the following month's source table. The cleaned monthly table retained records starting in the month being prepared. This allowed records appearing in the following month's file but belonging to the current month to be brought into the appropriate cleaned table.

A ride that started on the last day of a month and ended in the next month remained assigned to the month in which it started. This kept the monthly assignment consistent across the analysis period.

### 3. Invalid ride durations

For duration-based analysis, rides were included only when:

- `ended_at` was later than `started_at`; and
- the calculated ride duration was less than 24 hours.

Negative-duration and zero-duration records were excluded from duration calculations. Rides lasting 24 hours or more were also excluded from duration-based analysis because they could distort typical ride-duration measures.

These filters were applied to duration analyses; they were not intended to remove otherwise valid trips from every ride-volume analysis.

### 4. Station data

Station fields were not required for every analysis. Records with missing station information could still contribute to ride-volume, duration, time-pattern, and bike-type analyses. Station-specific comparisons used the relevant non-null station fields.

The station ID-to-name checks also highlighted that a station ID could be associated with more than one station name in the source data. Station results should therefore be interpreted with this source-data limitation in mind.

### 5. Consolidated analysis table

After preparing the monthly tables, I combined them into a single cleaned table in BigQuery for consistent analysis across the full two-year period.

The SQL folder is organized by stage: data integrity checks, data cleaning, exploratory data analysis (EDA), and business analysis. The individual query files are listed in the [`SQL/`](SQL/) folder.

## Analysis approach

I approached the analysis in four stages:

1. **Validate the source data.** I checked the monthly files for missing or inconsistent values, duplicate ride IDs, timestamp issues, unusual durations, and station inconsistencies.
2. **Clean and combine the data.** I applied the preparation rules described above, created cleaned monthly tables, and brought them together into one table for analysis.
3. **Explore the data with SQL.** I used exploratory data analysis (EDA) to understand the overall split between rider types and how trip activity changes over time.
4. **Focus on the business question.** I compared ride duration, monthly and seasonal trends, weekday and hourly patterns, and bike-type preferences to identify differences that could inform membership marketing. I then brought the results into Tableau.

### Analysis summary

The analysis points to two broad differences. Annual members generate the larger share of trips and show a stronger weekday and commute-hour pattern. Casual riders account for a larger share of weekend activity and tend to take longer rides. The monthly and seasonal views also show that casual riding remains substantial outside the winter period. These patterns give Cyclistic a basis for testing campaigns around weekend use, longer rides, and periods of stronger demand.

The SQL analysis queries are grouped by purpose in the repository:

- **Exploratory data analysis (EDA):** ride distribution by rider category and temporal ride distribution.
- **Business analysis:** ride duration, seasonal, monthly, weekly, hourly, and bike-type patterns.

## Dashboard preview

The Tableau dashboard brings the main comparisons together, including overall ride behavior, when riders use the bikes, and how ride duration varies by day and season.

![Cyclistic bike-share analysis dashboard preview](Visualizations/dashboard_preview.png)

## Key findings

The dashboard summarizes approximately **11.4 million trips** across 2024–2025. A few differences stand out as especially relevant to Cyclistic’s goal of growing annual memberships:

### 1. Casual riders make up a substantial share of trips

Annual members account for the larger overall share of rides, but casual riders still generate more than a third of all trips. That gives Cyclistic a meaningful audience to engage with membership campaigns.

### 2. Casual riding is relatively more weekend-oriented

Both groups ride more on weekdays, but weekends make up a larger share of casual activity than member activity. The weekday-versus-weekend comparison shows a clearer weekday skew among members, while casual use is more evenly split. This is a useful behavioral difference to build a targeted campaign around.

### 3. Casual rides tend to last longer

The dashboard shows a longer average ride duration for casual riders than for annual members. The gap is visible across days of the week, with the longest average rides for both groups occurring over the weekend. This suggests that membership campaign should explain the available pass options and benefits in a way that helps longer-duration riders judge which option suits their actual usage.

### 4. The two groups have different time-of-day patterns

Member activity is more pronounced around typical morning and late-afternoon commute periods on weekdays. Casual activity is more spread through the day and has a stronger weekend presence. These patterns can help Cyclistic decide when and where to reach each audience.

### 5. Casual demand is strongest in the warmer parts of the year

The seasonal and monthly views show higher casual-rider activity in spring, summer, and autumn than in winter, with summer standing out in the seasonal comparison. Cyclistic can use this timing to plan membership campaigns ahead of periods when casual riding is already increasing.

**Interpretation note:** These are patterns in trip records, not proof of why someone rides. Commute-oriented and leisure-oriented use are reasonable interpretations of the timing patterns, but the dataset does not record trip purpose or a rider’s reason for choosing a pass.

## Recommendations

### 1. Run weekend-focused membership campaigns

**Why:** Weekends account for a larger share of casual rides than member rides, and casual trips are also longer on average. Cyclistic could test weekend campaigns that explain how annual membership compares with casual passes for people who ride regularly on weekends. The message should focus on clear, verified pass benefits rather than assuming every longer ride would be cheaper under a membership.

### 2. Reach potential members around weekday commute periods

**Why:** Member rides show pronounced morning and late-afternoon peaks on weekdays, while casual activity is spread more broadly across the day. Cyclistic could test location- and time-specific membership messaging around these weekday peaks, presenting membership as a convenient option for people whose riding becomes part of a regular routine.

### 3. Time campaigns ahead of spring and summer demand

**Why:** Casual ride volume rises in the warmer seasons and is highest in the summer seasonal comparison. Cyclistic could begin awareness and membership campaigns before this increase, then reinforce them during the busier months when casual riders are already using the service more often.

**How to measure success:** Track membership sign-ups, conversion rate among campaign audiences, campaign engagement, and cost per acquired member. Compare results across campaign periods and audience groups to see which approach performs best. The trip data can help identify when to target riders, but campaign and membership data are needed to measure actual conversion.

## Limitations and considerations

- The analysis covers January 2024 through December 2025; it does not establish that the same patterns will continue in future periods.
- The data contains trip records, not personally identifiable information. It cannot be used to identify individual riders, link trips to pass purchases, or determine whether multiple trips belong to the same person.
- Trip counts represent rides, not unique customers.
- The data does not directly identify trip purpose. Commuting and leisure are possible interpretations of usage patterns, not conclusions that can be confirmed from these fields alone.
- Missing station fields limit station-specific analysis. Station ID and station-name inconsistencies also require care when interpreting station comparisons.
- Rides with zero or negative duration and rides lasting 24 hours or more are excluded from duration-based calculations. This can affect duration summaries but does not automatically exclude those records from all other analyses.
- Electric scooters were excluded from the bike-type comparison because their availability in the study data was limited.
- The recommendations are based on observed trip patterns. Additional information, such as membership pricing, customer research, campaign engagement, and conversion data, would be needed to assess why casual riders choose a pass and what would persuade them to become members.

## Repository structure

```text
cyclistic-bike-share-analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_data_integrity/
│   │   ├── 01_initial_data_checks.sql
│   │   ├── 02_timestamp_and_duration_checks.sql
│   │   ├── 03_station_checks.sql
│   │   └── 04_cross_month_duplicate_checks.sql
│   │
│   ├── 02_data_cleaning/
│   │   ├── 01_data_cleaning.sql
│   │   └── 02_combining_cleaned_tables.sql
│   │
│   ├── 03_exploratory_data_analysis/
│   │   ├── 01_ride_distribution_by_category.sql
│   │   └── 02_temporal_ride_distribution.sql
│   │
│   └── 04_business_analysis/
│       ├── 01_ride_duration_analysis.sql
│       ├── 02_seasonal_riding_patterns.sql
│       ├── 03_monthly_riding_patterns.sql
│       ├── 04_weekly_riding_patterns.sql
│       ├── 05_hourly_riding_patterns.sql
│       └── 06_bike_type_preferences.sql
│
└── Visualizations/
    ├── README.md
    └── dashboard_preview.png
│
└── Analysis and Recommendations/
    ├── README.md
    └── cyclistic_data_analysis_presentation_preview.pdf
    └── cyclistic_data_analysis_presentation.pptx
```

## How to explore the project

1. Start with the SQL folders in [`SQL/`](SQL/) and follow the workflow from data checks through cleaning, EDA, and business analysis.
2. Open [`Visualizations/`](Visualizations/) to explore the Tableau dashboard.
3. Open [`Analysis and Recommendations/`](Analysis-and-Recommendations/) to explore the findings and marketing recommendations and see how the analysis connects back to Cyclistic’s membership-growth goal.

## References and acknowledgements

- **Google Data Analytics Professional Certificate – Cyclistic case study:** *Case Study 1: How does a bike-share navigate speedy success?*
- **Divvy System Data:** [https://divvybikes.com/system-data](https://divvybikes.com/system-data)
- **Divvy Data License Agreement:** [https://divvybikes.com/data-license-agreement](https://divvybikes.com/data-license-agreement)
- **Google BigQuery documentation:** [https://cloud.google.com/bigquery/docs](https://cloud.google.com/bigquery/docs)
- **Tableau documentation:** [https://help.tableau.com/](https://help.tableau.com/)

This project was completed as part of the Google Data Analytics Professional Certificate learning experience. The analysis workflow, SQL queries, data preparation decisions, interpretations, and visualizations presented here are my own work.
