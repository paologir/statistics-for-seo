# A small decision analysis 1

# Each visitor spends $2.53 on average, a video ad costs $0.25 
# and a text ad costs $0.05. 
# Let's figure out the probable profit when using video ads and text ads!

visitor_spend <- 2.53
video_cost <- 0.25
text_cost <- 0.05

# Add the column posterior$video_profit
posterior$video_profit <- posterior$video_prop * visitor_spend - video_cost

# Add the column posterior$text_profit
posterior$text_profit <- posterior$text_prop * visitor_spend - text_cost

head(posterior)

# Visualize the video_profit and text_profit columns
hist(posterior$video_profit)
hist(posterior$text_profit)

# A small decision analysis 2
# Using the columns video_profit and text_profit that you added 
# to posterior in the last exercise, let's conclude the decision analysis.

# Add the column posterior$profit_diff
posterior$profit_diff <- posterior$video_profit - posterior$text_profit
# Visualize posterior$profit_diff
hist(posterior$profit_diff)
# Calculate a "best guess" for the difference in profits
median(posterior$profit_diff)
# Calculate the probability that text ads are better than video ads
mean(posterior$profit_diff<0)

# Right! Even though text ads get a lower proportion of clicks, 
# they are also much cheaper. 
# And, as you have calculated, there is a 63% probability that text ads 
# are better.