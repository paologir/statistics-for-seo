## Google Search Console data analysis with R
## This script shows how to connect to Google Search Console API,
## extract SEO data, and analyze top queries.

## Install searchConsoleR if you haven't got it already
if(!require(searchConsoleR)) install.packages("searchConsoleR")
library(searchConsoleR)

## Authentication with Service Account
## Replace with the path to your own Google Service Account JSON key file
## See: https://code.markedmondson.me/searchConsoleR/articles/authentication.html
JSON_KEY_FILE <- 'path/to/your-service-account-key.json'
scr_auth(json_file = JSON_KEY_FILE)

sc_websites <- list_websites()
sc_websites

## Replace with your own website URL
SITE_URL <- "https://www.example.com"

seo_data <- search_analytics(SITE_URL, dimensions = c("date","query"))

seo_data3 <- search_analytics(SITE_URL, dimensions = c("query"))

it_desktop_queries <-
  search_analytics(SITE_URL,
                   "2020-02-01", "2020-05-01",
                   c("query", "page"),
                   dimensionFilterExp = c("device==DESKTOP","country==ITA"),
                   searchType="web", rowLimit = 100)

# Remove branded search terms (replace "mybrand" with your brand name)
nobrand <- seo_data[!grepl("mybrand", seo_data$query), ]

# Aggregate clicks by query
clicks_by_query <- aggregate(clicks ~ query, data = seo_data, sum)

# Sort queries by clicks (descending)
clicks_by_query <- clicks_by_query[order(-clicks_by_query$clicks),]

# Select top 10 queries by clicks
top_10_queries <- head(clicks_by_query, 10)

# Print results
print(top_10_queries)

# Calculate total clicks
total_clicks <- sum(seo_data$clicks)

# Select top 10 queries
top_10_queries <- head(sort(seo_data$query, decreasing = TRUE), 10)

# Calculate clicks from top 10 queries
top_10_clicks <- sum(seo_data$clicks[seo_data$query %in% top_10_queries])

# Calculate percentage of clicks from top 10 queries
percent_top_10_clicks <- top_10_clicks / total_clicks * 100

# Display result
cat(sprintf("Le prime 10 queries rappresentano il %.2f%% dei clic totali.", percent_top_10_clicks))


# Select data for top 3 queries by clicks
top_3_queries <- head(clicks_by_query, 3)
seo_data_top3 <- subset(seo_data, query %in% top_3_queries$query)

# Create time series for clicks, impressions and positions for each of the 3 queries
clicks_ts <- ts(seo_data_top3$clicks, start = min(seo_data_top3$date), frequency = 365)
impressions_ts <- ts(seo_data_top3$impressions, start = min(seo_data_top3$date), frequency = 365)
positions_ts <- ts(seo_data_top3$position, start = min(seo_data_top3$date), frequency = 365)

# Split dataset into three sub-datasets, one for each query
seo_data_query1 <- subset(seo_data_top3, query == top_3_queries$query[1])
seo_data_query2 <- subset(seo_data_top3, query == top_3_queries$query[2])
seo_data_query3 <- subset(seo_data_top3, query == top_3_queries$query[3])

# Create time series for each query
clicks_ts_query1 <- ts(seo_data_query1$clicks, start = min(seo_data_query1$date), frequency = 365)
impressions_ts_query1 <- ts(seo_data_query1$impressions, start = min(seo_data_query1$date), frequency = 365)
positions_ts_query1 <- ts(seo_data_query1$position, start = min(seo_data_query1$date), frequency = 365)

clicks_ts_query2 <- ts(seo_data_query2$clicks, start = min(seo_data_query2$date), frequency = 365)
impressions_ts_query2 <- ts(seo_data_query2$impressions, start = min(seo_data_query2$date), frequency = 365)
positions_ts_query2 <- ts(seo_data_query2$position, start = min(seo_data_query2$date), frequency = 365)

clicks_ts_query3 <- ts(seo_data_query3$clicks, start = min(seo_data_query3$date), frequency = 365)
impressions_ts_query3 <- ts(seo_data_query3$impressions, start = min(seo_data_query3$date), frequency = 365)
positions_ts_query3 <- ts(seo_data_query3$position, start = min(seo_data_query3$date), frequency = 365)

# Plot positions over time for top 3 queries
par(mfrow=c(3,1))

plot(positions_ts_query1, main = top_3_queries$query[1])
plot(positions_ts_query2, main = top_3_queries$query[2])
plot(positions_ts_query3, main = top_3_queries$query[3])
