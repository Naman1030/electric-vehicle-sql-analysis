# Electric Vehicle Population Analysis (SQL)

## Dataset
This project uses the *Electric Vehicle Population Data* dataset published by the Washington State Department of Licensing.
The dataset contains records of electric vehicles registered in Washington state, including vehicle specifications, location details, and eligibility for clean alternative fuel incentives.

Source: Electric_Vehicle_Population_Data.csv

## What one row represents
Each row represents a single registered electric vehicle in Washington state at the time of data collection.

## Key Columns Overview
- Vehicle details: Make, Model, Model Year, Electric Vehicle Type
- Performance: Electric Range
- Location: County, City, State, Postal Code, Census Tract, Legislative District
- Policy related: Clean Alternative Fuel Vehicle (CAFV) eligibility

## Stakeholders
- Government and policy makers monitoring EV adoption
- Urban and transportation planners
- EV manufacturers and market analysts
- Environmental and sustainability researchers

## Questions I want to answer
- How has electric vehicle adoption changed over model years?
- Which counties and cities have the highest EV registrations?
- Which manufacturers dominate the EV market in Washington?
- How does electric range vary across manufacturers and model years?
- What proportion of vehicles are eligible for clean alternative fuel incentives?
- Are there geographic patterns in EV adoption across legislative districts?

## Data Type Decisions
- Model Year: numeric (time-based trend analysis)
- Electric Range: numeric (performance metric)
- Legislative District: integer but treated as categorical
- Postal Code and Census Tract: text (identifiers, not measurable quantities)

## Assumptions
- Each record corresponds to a unique vehicle registration.
- Location fields correctly represent where the vehicle is registered.
- Model year reflects the vehicle’s manufacturing year, not registration year.

## Limitations
- Dataset is limited to Washington state only.
- No population or income data is available for per-capita or socioeconomic analysis.
- Charging infrastructure availability is not included.
## Core Analysis

### BEV vs PHEV Comparison
- Battery Electric Vehicles (BEVs) have significantly higher average electric range than Plug-in Hybrid Electric Vehicles (PHEVs).
- Electric range analysis excludes zero values to avoid distortion from non-reported ranges, especially in PHEVs.

### Adoption Over Time
- Electric vehicle adoption remains minimal before 2010.
- A sharp increase in registrations is observed after 2011.
- BEVs consistently outnumber PHEVs in later years, indicating a shift toward fully electric vehicles.

### Electric Range Trends
- Average BEV electric range increases over model years, reflecting advancements in battery technology.
- Temporary dips in average range occur during market expansion years when lower-range models are introduced.
