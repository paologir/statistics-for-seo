# How many visitors could your site get (1)?
# To get more visitors to your website you are considering paying for an ad
# to be shown 100 times on a popular social media site. 
# According to the social media site, their ads get clicked on 10% of the time.

# Fill in the parameters
n_samples <- 100000
n_ads_shown <- 100
proportion_clicks <- 0.10
n_visitors <- rbinom(n_samples, size = n_ads_shown, 
                     prob = proportion_clicks)

# Visualize n_visitors
hist(n_visitors)

# Question
# You would like the ad campaign to result in at least 5 visitors to your site.

# Eyeballing the plot you just produced, what is the probability 
# you will get 5 or more visitors because of the ad?

# 90%


# Adding a prior to the model
# You're not so sure that your ad will get clicked on exactly 10% of the time. 
# Instead of assigning proportion_clicks a single value you are now 
# going to assign it a large number of values drawn from a probability distribution.

# For now, we are going to assume that it's equally likely 
# that proportion_clicks could be as low as 0% or as high as 20%. 
# These assumptions translate into a uniform distribution which you 
# can sample from in R like this:

x <- runif(n = n_samples, min = 0.0, max = 0.2)

# Replace the single value that is assigned to proportion_clicks with n_samples samples produced by runif as above.

n_samples <- 100000
n_ads_shown <- 100

# Update proportion_clicks
proportion_clicks <- runif(n = n_samples, min = 0.0, max = 0.2)
n_visitors <- rbinom(n = n_samples, size = n_ads_shown, prob = proportion_clicks)

# Because the rbinom function is vectorized the first value 
# of proportion_clicks is used to sample the first value in n_visitors, 
# the second value in proportion_clicks is used for the second in 
# n_visitors, and so on. 
# The result is that the samples in n_visitors now also incorporate 
# the uncertainty in what the underlying proportion of clicks could be.

# Visualize proportion clicks
hist(proportion_clicks)

# You shouldn't be surprised to see that the uncertainty over proportion_clicks is 
# just as you specified it to be: Uniform between 0.0 and 0.2 
# (except for some small variations in the height of the bars because 
# we took a random sample using runif).

# Now, visualize the uncertainty in n_visitors again using the hist function.

# Visualize n_visitors
hist(n_visitors)

# Question
# This looks very different from the histogram of n_visitors we got 
# in the last exercise when proportion_clicks was exactly 0.1. 
# With the added uncertainty in proportion_clicks the uncertainty 
# over the number of visitors we 'll get also increased.

# Eyeballing the plot you just produced, what is the probability you will 
# get 5 or more visitors because of the ad?

# 70%
