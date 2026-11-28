# Cyclistic Bike-Share Analysis

## Project Overview
This project analyzes Cyclistic bike-share usage to understand how **annual members and casual riders use Cyclistic bikes differently** and to identify patterns that can inform strategies for encouraging casual riders to become annual members.

## Business Question
**How do annual members and casual riders use Cyclistic bikes differently?**

## Tools
- **Excel** — initial data inspection and cleaning.
- **SQL Server / SQL Server Management Studio (SSMS)** — data preparation, validation, transformations, and analysis.
- **Tableau Desktop** — individual visualizations and dashboard development.

## Data and Study Period
- **Study period:** April 2025–March 2026.
- **Final dataset:** 5,620,533 ride records.

The analysis examines ride distribution, seasonal usage, ride duration, weekday-versus-weekend usage, station activity, and trip distance.

## Data Limitations
- Some station-name information was missing.
- Negative ride-duration values were identified during validation and addressed during data preparation.
- The analysis describes observed usage patterns; it does not establish causation or directly measure conversion from casual riders to annual memberships.

## Key Findings
- **Ride volume:** 3,605,038 member rides and 2,015,495 casual rides in the analyzed dataset.
- **Ride duration:** Average ride duration across the dataset was approximately 14.8 minutes.
- **Trip distance:** Average trip distance was approximately 2.11 km for casual riders and 2.22 km for members.
- The analysis also compares the two rider groups across seasonal usage, weekday/weekend patterns, and station activity.

## Recommendations
- Use the observed differences in rider behavior to inform targeted campaigns aimed at converting casual riders into annual members.
- Consider when and where casual riders are most active when planning promotions.
- Continue monitoring rider patterns to assess whether future marketing initiatives align with membership-conversion goals.

## Deliverables
- **Final report:** `Final report.pdf`
- **Tableau workbook:** Packaged Tableau workbook (`.twbx`)
- **Individual visualizations:** Exported PNG charts.
- **SQL scripts:** Cleaning, validation, and analysis queries.

## Project Folder Structure
A suggested structure for navigating the project files:

```text
Cyclistic Analysis/
├── Final report.pdf
├── Cyclistic_Analysis.twbx
├── Individual Visualizations/
│   ├── 01_Ride_Distribution.png
│   ├── 02_Monthly_Rides_by_Rider_Type.png
│   ├── 03_Ride_Duration.png
│   ├── 04_Weekday_vs_Weekend_Usage.png
│   ├── 05_Top_10_Starting_Stations_Casual.png
│   ├── 06_Top_10_Starting_Stations_Members.png
│   ├── 07_Top_10_Ending_Stations_Members.png
│   ├── 08_Top_10_Ending_Stations_Casual.png
│   └── 09_Trip_Distance.png
└── SQL Scripts/
    └── SQL cleaning, validation, and analysis queries
```

*Update filenames or add links if the project is published online. This README is intended to guide reviewers to the report, Tableau workbook, exported charts, and SQL scripts.*
