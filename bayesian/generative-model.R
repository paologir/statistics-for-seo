# The generative zombie drug model
# Run this code to generate a simulated dataset. 
# Assume the underlying proportion of success 
# of curing a zombie is 42% and that you administer the drug to 100 zombies.

# Set parameters
prop_success <- 0.42
n_zombies <- 100

# Simulating data
data <- c()
for(zombie in 1:n_zombies) {
  data[zombie] <- runif(1, min = 0, max = 1) < prop_success
}
data <- as.numeric(data)
data


# Count cured
data <- data[zombie]
data


# Take the binomial distribution for a spin
# It turns out that the generative model you ran last exercise already 
# has a name. It's called the binomial process or the binomial distribution. 
# In R you can use the rbinom function to simulate data from a binomial 
# distribution. The rbinom function takes three arguments:

# n The number of times you want to run the generative model
# size The number of trials. (For example, the number of zombies you're giving the drug.)
# prob The underlying proportion of success as a number between 0.0 and 1.0.

# Try out rbinom
rbinom(n = 1, size = 100, prob = 0.42)


# Change the parameters. Lancio n=200 simulazioni
rbinom(n = 200, size = 100, prob = 0.42)
