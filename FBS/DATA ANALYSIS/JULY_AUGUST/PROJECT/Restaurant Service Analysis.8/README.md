Restaurant Data Analysis
Project Overview
This project focuses on analyzing restaurant data from Zomato to understand restaurant categories, customer preferences, ratings, online ordering adoption, table booking availability, and pricing patterns.

The project combines Python-based Exploratory Data Analysis (EDA) with an interactive Power BI dashboard to generate meaningful insights and business recommendations.
Business Objectives
The analysis aims to answer the following questions:
- Which restaurant categories dominate the marketplace?
- How many restaurants provide online ordering and table booking?
- Does online ordering have a relationship with customer ratings?
- Which restaurants receive the highest customer votes?
- Which restaurant categories have the highest average cost?
- Is there a correlation between customer votes and ratings?
- Are there any significant outliers in customer voting?
Dataset Description
- Total Records: 148 restaurants
- Total Features: 7 columns
- Dataset Type: Restaurant marketplace data
Dataset Features
Column	Description
Restaurant Name	Name of the restaurant
Online_Order	Online ordering availability
Book_Table	Table booking availability
Rate	Customer rating out of 5
Votes	Total customer votes
Approx_Cost	Approximate cost for two people
Listed_In(Type)	Restaurant category


Tools & Technologies
- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Microsoft Power BI
- Microsoft Excel
Project Workflow
1. Data Understanding
- Loaded the dataset using Pandas.
- Examined dataset dimensions and data types.
- Used descriptive statistics to understand numerical features.
2. Data Cleaning & Preprocessing
- Checked missing values.
- Verified duplicate records.
- Removed the /5 suffix from restaurant ratings.
- Converted ratings into numerical values.
- Renamed columns for better readability.
- Exported the cleaned dataset.
3. Exploratory Data Analysis (EDA)
- Restaurant category distribution.
- Table booking availability.
- Top 5 restaurants by customer votes.
- Average cost by restaurant category.
- Correlation between votes and ratings.
- Rating distribution.
- Online vs. offline ordering comparison.
- Outlier detection using the IQR method.
4. Data Visualization
Created visualizations using:
- Matplotlib
- Seaborn
- Subplots
- Pie charts
- Bar charts
- Histograms
- Scatter plots
- Heatmaps
- Boxplots
5. Power BI Dashboard
Developed a two-page dashboard to analyze:
- Restaurant marketplace distribution.
- Online ordering and table booking adoption.
- Customer engagement and top restaurants.
- Average cost and ratings across categories.
Key Findings
- Analyzed 148 restaurants across 7 features.
- Average customer rating: 3.63/5.
- Average cost for two: ₹418.24.
- Total customer votes: 39,192.
- Only 5.4% of restaurants offer table booking.
- 39.2% of restaurants support online ordering.
- Online-ordering restaurants have an average rating of 3.86 compared with 3.49 for offline-only restaurants.
- Dining is the largest category, accounting for 74.3% of listings.
- Onesta, Empire Restaurant, and Meghana Foods are among the top restaurants by customer votes.
- Votes and ratings have a moderate positive correlation of approximately 0.49.
- Identified 19 high-vote outliers using the IQR method.
Business Insights
1. Online ordering adoption can be improved, particularly among Dining restaurants.
2. Table booking facilities present an opportunity for restaurants targeting premium dining customers.
3. Restaurants with low customer engagement could benefit from review-generation strategies.
4. Customer votes and ratings can help identify popular restaurants and understand customer engagement.
5. Restaurant categories differ considerably in their average pricing.
Project Files
- Analysis.ipynb – Python analysis and visualizations.
- Raw Data.csv – Original dataset.
- Xl.csv – Cleaned dataset.
- BI.pbix – Power BI dashboard.
- Restaurant_Insights_and_Analytics_Report.pdf – Detailed project report.
Conclusion
This project demonstrates how Python and Power BI can be used together to transform raw restaurant data into meaningful business insights. The analysis helps understand customer engagement, restaurant performance, digital service adoption, and pricing differences across restaurant categories.
