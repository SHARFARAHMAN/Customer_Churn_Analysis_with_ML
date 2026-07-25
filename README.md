Customer Churn Analytics & Prediction

Business Question-
How can customer demographics, account characteristics, and service usage patterns be analyzed to identify the primary drivers of customer churn and support proactive customer retention strategies?

Dataset-
Source: IBM Telco Customer Churn Dataset (Kaggle)
Size: 7,000+ customer records with 20+ demographic, account and service-related attributes.
Description: The dataset contains customer demographic information, subscription details, account tenure, contract type, payment methods, monthly charges and churn status. It is widely used for customer retention analytics and churn prediction.

Tech Stack-
SQL (PostgreSQL): Data extraction, cleaning and KPI generation
Python (Pandas, NumPy): Data cleaning and preprocessing
Matplotlib & Seaborn: Exploratory Data Analysis (EDA)
Scikit-learn: To deploy Logistic Regression to predict binary outcomes (churn/ no churn).
Jupyter Notebook: End-to-end analysis workflow

Key Findings-
Customers on Month-to-Month contracts exhibit substantially higher churn than customers on One-Year or Two-Year contracts.
Short-tenure customers are significantly more likely to leave compared to long-term customers.
Customers with higher monthly charges demonstrate increased churn risk.
Electronic payment methods show relatively higher churn rates compared to automatic payment options.
Long-term contracts combined with automatic payment methods are associated with stronger customer retention.

Business Recommendations-
Encourage Month-to-Month customers to migrate to longer-term contracts through targeted incentives.
Launch proactive retention campaigns for customers during their first year of service.
Offer personalized discounts to high-value customers exhibiting elevated churn risk.
Promote automatic payment enrollment to improve customer retention.
Deploy predictive churn scoring to identify at-risk customers before cancellation.

Files-

data.csv: the raw dataset 
index.html: the dashboard providing insights into drop factors, charge patterns, and customer ledger.
Customer_Churn_Telco.sql: contains the SQL queries to extract insights from the data
Telco Customer Churn.ipynb: The .ipynb file which contains the code  for data cleaning, EDA, and modeling.

Methodology-

The project follows a complete end-to-end customer analytics workflow beginning with data preprocessing and exploratory analysis. Customer records were cleaned by handling missing values, removing irrelevant attributes and transforming categorical variables into machine learning-ready formats.
Exploratory Data Analysis was conducted to understand customer demographics, subscription behavior, account characteristics and churn distribution. Statistical summaries together with visualizations were used to identify important patterns, correlations and potential churn indicators.
Following data preparation, an Artificial Neural Network (ANN) was developed using TensorFlow/Keras to predict customer churn. Model performance was evaluated using standard classification metrics. Finally, an interactive Power BI dashboard was designed to communicate business KPIs, customer segments and churn trends, enabling stakeholders to monitor customer retention and support data-driven decision making.