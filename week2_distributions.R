# Slide 9
# Simulated daily aphid consumption by 100 lady beetles
#frequency distribution
set.seed(100)

aphids_eaten <- rnorm(
  n = 300,
  mean = 95,
  sd = 20
)

# Round to whole aphids and prevent negative values
aphids_eaten <- pmax(0, round(aphids_eaten))

# Plot the distribution
hist(
  aphids_eaten,
  breaks = 12,
  main = "How many aphids does a lady beetle eat?",
  xlab = "Aphids consumed per day",
  ylab = "Number of lady beetles",
  col = "lightblue",
  border = "white"
)


#Slide 10: make it a probability distribution
# Plot histogram with normal curve
hist(
  aphids_eaten,
  breaks = 12,
  probability = TRUE,
  main = "what is the pobability that a lady beetle eat x aphids?",
  xlab = "Aphids consumed per day",
  ylab = "Density",
  col = "lightblue",
  border = "white"
)

# Overlay normal curve using the sample mean and SD
curve(
  dnorm(x, mean = mean(aphids_eaten), sd = sd(aphids_eaten)),
  add = TRUE,
  col = "darkblue",
  lwd = 3
)

#slide 13: right skewed negative binomial for parasite burden

set.seed(42)

parasites <- rnbinom(300, size = 1.5, mu = 10)

hist(parasites,
     breaks = 20,
     col = "lightblue",
     border = "white",
     main = "Parasite burden",
     xlab = "Parasites per host",
     ylab = "Number of hosts")

#slide 14- uniform distribution

sampling_time <- runif(300, min = 0, max = 24)

hist(sampling_time,
     breaks = seq(0, 24, by = 2),
     col = "lightblue",
     border = "white",
     main = "Random sampling times",
     xlab = "Hour of day",
     ylab = "Number of observations")

#slide 15: bimodal distribution 
body_mass <- c(
  rnorm(150, mean = 20, sd = 2),
  rnorm(150, mean = 30, sd = 3)
)

hist(body_mass,
     breaks = 20,
     col = "lightblue",
     border = "white",
     main = "Body mass across developmental stages",
     xlab = "Body mass (mg)",
     ylab = "Number of insects")

#Slide 16: poisson distribution

aphid_arrivals <- rpois(200, lambda = 3)

hist(
  aphid_arrivals,
  breaks = seq(-0.5, max(aphid_arrivals) + 0.5, by = 1),
  col = "lightblue",
  border = "white",
  main = "Aphid arrivals per plant",
  xlab = "Number of aphids arriving",
  ylab = "Number of plants"
)

#slide 17: gamma distribution
set.seed(42)

development_time <- rgamma(
  200,
  shape = 9,
  scale = 2
)

hist(
  development_time,
  breaks = 20,
  col = "lightblue",
  border = "white",
  main = "Time to adult emergence",
  xlab = "Development time (days)",
  ylab = "Number of insects"
)
