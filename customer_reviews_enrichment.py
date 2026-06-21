# Installing python packages
## pip install pandas nltk pyodbc sqlalchemy --user

import pandas as pd
import pyodbc
import warnings
import nltk
from nltk.sentiment.vader import SentimentIntensityAnalyzer

# Downloading VADER lexicon for sentiment analysis 
nltk.download('vader_lexicon')

# The function below is created to make a connection with the database and output a result when called
def fetch_data_from_sql():

    # The below code creates the connection between python and the databse
    cnxn = pyodbc.connect(
        "Driver={SQL Server};"
        "Server=DESKTOP-8ALG7ML\SQLEXPRESS;"
        "Database=PortfolioProject_MarketingAnalytics;"
        "Trusted_Connection=yes;"
    )

    # The SQL query we want to output is defined in query
    query = 'SELECT * FROM dbo.customer_reviews'

    df = pd.read_sql(query, cnxn)

    return df

customer_reviews_df = fetch_data_from_sql()
#print(customer_reviews_df['ReviewText'])

# will take a sentence as an input and calculate sentiment score using vader
def calcluate_sentiment(sentence):
    sid = SentimentIntensityAnalyzer()
    sentiment_dict = sid.polarity_scores(sentence)

    return sentiment_dict['compound']

# A function to use the rating column and senitment scores to categorise them
def categorise_sentiment(score, rating):

    # Uses both the sentiment score and rating to determine a catergory
    if score >= 0.05: # Positive sentiment score
        if rating >= 4: # High Rating
            return "Positive"
        elif rating == 3: # Neutral Rating 
            return "Mixed Positive"
        else:
            return "Mixed Negative"

    elif score < 0.05: # Negative sentiment score
        if rating <= 2: # Low Rating 
            return "Negative"
        elif rating == 3: # Neutral Rating 
            return "Mixed Negative"
        else:
            return "Mixed Postive"
    
    else: # Neutral sentiment score
        if rating >= 4: # High Rating
            return"Positive"
        elif rating <= 2: # Low Rating 
            return "Negative"
        else:
            return "Neutral"

# Defines a new df column "SentimentScore", which is the result of the contents in "ReviewText" going through the calculate_sentiment function
customer_reviews_df['SentimentScore'] = customer_reviews_df['ReviewText'].apply(calcluate_sentiment)

# Runs Sentiment Score and Rating through the Categorise_Sentiment function and outputs it into the 'SentimentCategory' column
customer_reviews_df['SentimentCategory'] = customer_reviews_df.apply(
    lambda row: categorise_sentiment(row['SentimentScore'], row['Rating']), axis = 1
)

# Prints the first few rows of the df
print(customer_reviews_df.head())

# Saves the new df to a CSV file
customer_reviews_df.to_csv('fact_customer_reviews_with_sentiment.csv', index=False)