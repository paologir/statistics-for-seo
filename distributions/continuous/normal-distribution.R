library(lattice)
library(BEST)

# rnorm, dnorm, and the weight of newborns
#  Here is a small data set with the birth weights of six newborn babies in grams.

peso <- c(3164, 3362, 4435, 3542, 3578, 4529)
mean(peso)
sd(peso)

# Assign mu and sigma
mu <- 3700
sigma <- 550

weight_distr <- rnorm(n = 100000, mean = mu, sd = sigma)
hist(weight_distr, 60, xlim = c(0, 6000), col = "lightgreen")

# Create weight
weight <- seq(0, 6000, by = 100)

# Calculate likelihood
likelihood <- dnorm(weight, mu, sigma)
likelihood

# Plot the distribution of weight
plot(weight, likelihood, type = "h")




# The IQ of a bunch of zombies
iq <- c(55, 44, 34, 18, 51, 40, 40, 49, 48, 46)
# Defining the parameter grid
pars <- expand.grid(mu = seq(0, 150, length.out = 100), 
                    sigma = seq(0.1, 50, length.out = 100))
# Defining and calculating the prior density for each parameter combination
pars$mu_prior <- dnorm(pars$mu, mean = 100, sd = 100)
pars$sigma_prior <- dunif(pars$sigma, min = 0.1, max = 50)
pars$prior <- pars$mu_prior * pars$sigma_prior
# Calculating the likelihood for each parameter combination
for(i in 1:nrow(pars)) {
  likelihoods <- dnorm(iq, pars$mu[i], pars$sigma[i])
  pars$likelihood[i] <- prod(likelihoods)
}
# Calculate the probability of each parameter combination
pars$probability <- pars$likelihood * pars$prior
pars$probability <- pars$probability / sum(pars$probability)

levelplot(probability ~ mu * sigma, data = pars)


# Sampling from the zombie posterior
head(pars)

sample_indices <- sample( nrow(pars), size = 10000,
                          replace = TRUE, prob = pars$probability)
head(sample_indices)
pars_sample <- pars[sample_indices, c("mu","sigma")]

# Visualize the mean IQ
hist(pars_sample$mu)

# Calculate quantiles
quantile(pars_sample$mu,c(0.025,0.5,0.975))


head(pars_sample)
pred_iq <- rnorm(10000, mean = pars_sample$mu, 
                 sd = pars_sample$sigma)

# Visualize pred_iq
hist(pred_iq)

# Calculate the probability of a zombie being "smart" (+60 IQ)
mean(pred_iq >=60)


# The BEST models and zombies on a diet

# Zombies are stupid, but you and your colleagues at the National Zombie 
#Research Laboratory are interested in how diet affects zombie intelligence. 
#You have done a small experiment where you measured the IQ of 10 zombies on a 
# regular diet and 10 zombies on a brain-based diet. 
# The hypothesis is that zombies that eat more brains perform better on IQ tests. 
# To the right, the data from the experiment is put into the variables iq_brains 
# and iq_regular.

# The IQ of zombies on a regular diet and a brain based diet.
iq_brains <- c(44, 52, 42, 66, 53, 42, 55, 57, 56, 51)
iq_regular <- c(55, 44, 34, 18, 51, 40, 40, 49, 48, 46)

# Calculate the mean difference in IQ between the two groups
mean(iq_brains) - mean(iq_regular)

# Fit the BEST model to the data from both groups
best_posterior <- BESTmcmc(iq_brains, iq_regular)

# Plotthe model result
plot(best_posterior)

