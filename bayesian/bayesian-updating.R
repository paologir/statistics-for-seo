# Update a Bayesian model with data

# You ran your ad campaign, and 13 people clicked and visited your site 
# when the ad was shown a 100 times. 
# You would now like to use this new information to update 
# the Bayesian model.

# The model you put together in the last exercise resulted in two vectors: 
# (1) proportion_clicks that represents the uncertainty regarding 
# the underlying proportion of clicks and 
# (2) n_visitors which represents the uncertainty regarding the number 
# of visitors you would get. 
# We have now put these vectors into a data frame for you called prior.

n_samples <- 100000
n_ads_shown <- 100

# Update proportion_clicks
proportion_clicks <- runif(n = n_samples, min = 0.0, max = 0.2)
n_visitors <- rbinom(n = n_samples, size = n_ads_shown, prob = proportion_clicks)


# Create the prior data frame
prior <- data.frame(proportion_clicks, n_visitors)

# Examine the prior data frame
head(prior)

# The reason we've called it prior is because it represents the 
# uncertainty before (that is, prior to) having included the information 
# in the data. Let's do that now!
  
#  prior$n_visitors represented the uncertainty over how many visitors 
# you would get because of the ad campaign. 
# But now you know you got exactly 13 visitors.

# Update prior to include this information by conditioning on this data. 
# That is, filtering away all rows where prior$n_visitors isn't equal to 13. 
# Store the resulting data frame in posterior.

# Remember that you can subset data frame using the []-operator in R. 
# For example, the following would return only those rows where n_visitors == 13:

# prior[prior$n_visitors == 13, ]

# Create the posterior data frame
posterior <- prior[prior$n_visitors == 13, ]

# Visualize posterior proportion clicks
hist(posterior$proportion_clicks)

# Question

# This doesn't look at all like the uniform distribution between 0.0 
# and 0.2 we put into proportion_clicks before. 
# The whole distribution of samples now represent the posterior 
# (after the data) probability distribution over what proportion_clicks could be.
# Looking at the probability distribution over proportion_clicks what does 
# the model know about the underlying proportion of visitors clicking on the ad?

# It's likely between 7% and 19%.

# Assign posterior to a new variable called prior
prior <- posterior
# Take a look at the first rows in prior
head(prior)
# Replace prior$n_visitors with a new sample and visualize the result
n_samples <-  nrow(prior)
n_ads_shown <- 100
prior$n_visitors <- rbinom(n_samples, size = n_ads_shown,
                           prob = prior$proportion_clicks)
hist(prior$n_visitors)
# Calculate the probability that you will get 5 or more visitors
sum(prior$n_visitors >= 5) / length(prior$n_visitors)

# what is the probability of getting five or more visitors?
# 99%
