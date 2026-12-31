NHS TALKING THERAPIES DATA EXPLORATION 
Exploration of NHS Talking therapies monthly statisitcs for England from Februaruy 2025 to February 2926 via MySQL.


QUESTIONS THAT WERE INVESTIGATED

1. Across the whole of Enland what propotion of people refereed to the service went on to access it - by month?
2. Did the national recovery rate stay abve the 50% ideal throughout the 13 month period?
3. Which providers top the list in recivieing the most referrals?
4. Which providers meet the ideal 6-week waiting time standard (74% or more), and which providers keep missing it?
5. What is seen month by month in regards to referrals, accessing treatment and status of sompleting treatment?
6. Do providers that meet the standard waiting time also has better recovery rates?
7. Which providers exhibited warning signs (high deterioration, low recovery), and which were consistently strong? 

** findings dont exhibit a conclusive causal relationship between the variables but an assoication or relationship

HANDLING DATA 
- the Data was publicly available via the official NHS website. It was titled NHS Talkning Therpaies month statistics (key measures time series),
and contained 189,763 rows covering February 2025 to February 2026.
- The data was initially in long format with one row per orgnaisation, month and meaure.
Aproach:
a) Pivoting the data - I built a view, vw_providers_pivoted, that turns the long format into one row per provider per month, for a column for
each measure to allow for ease in analysis of the data and avoid repitition of CASE WHEN.
b) Looked at Englad as a whole first then providers - looked at data nationally before focusing on the providers.
c) Not every provider reported monthly - acknwowdlege that not every provider reports every month s- the pass rates where in accordance to each
providers own reported months.

KEY FINDINGS 
1. Across Engladn About 61 to 74 out of every 100 people referred accessed the service. Highest was in April 2024 (73.8) and lowed was February 2026 (60.7).
2. The National recovery rate hovered around the 50% ideal. The lowest was December 2025 (48.6%).
3. The Largest providers as of Februray 2025 in terms of referral count was Norfolk and sulfolk NHS foundation Trust (5,060), Midlands Partnership University NHS Foundation Trust (4,870),
and Greater Manchester Mental Health NHS foundation Trust(4,730).
4. 25 oprovider missed the six week standard in more than 3 months. Blacj country Healthcare NHS Foundation missed it in all the 6 months that is reports.
Midlands Partnership missed it in 6 out of 13 months and North London NHS Foundation Trust 7 of 13.
5. Recovery wasa higher where waiting times were met.Provider months that met the standarad averaes at 51,3% recovery rate compared to 46,6% for those that missed it (210).
6. Drop-out from treatment is visible month by month. For example Nortfolk and Suffolk in February 2025 had 5,060 referrals and 3,500 accessed the service.
Of the 4,485 referrals that ended 1,670 (37.2%) had finished a course of treatment 
7. When looking at red flags, Six Degrees Social Enterprise CIC and North East London NHS Foundation Trust had high referrals numbers but avergae deteriration close to 10% and
average rcver below 50% (38% anf 43%). Six Degress wnet above the 10% detriration in 3 months and North East London reported such in Decemebrs 2025 (a2% deteriration, 35% reovery)
8. The providers that were consistantly strong hoever was Devon Partnership NHS Trust remianing top 5 for recovery in 12 of 13 months, followe by Essex Partnership Univeristy NHF Foundation (11),
 and Croydon Psychological Therapies Service (9).
