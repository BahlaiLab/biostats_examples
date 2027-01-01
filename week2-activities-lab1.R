# Lab 1: 

# ACTIVITY 1: Amazon salaries
# Generate hypothetical annual compensation data

set.seed(42)

warehouse <- rnorm(6000, mean = 40000, sd = 6000)
delivery <- rnorm(2000, mean = 49000, sd = 7000)
operations <- rnorm(900, mean = 105000, sd = 25000)
software <- rnorm(800, mean = 220000, sd = 65000)
management <- rnorm(250, mean = 250000, sd = 80000)
executives <- rnorm(49, mean = 600000, sd = 250000)

bezos <- 1681840

# The function rnorm() generates random values from a normal distribution. Its arguments specify the number of observations, mean, and standard deviation.
# 
# set.seed(42) ensures that everyone generates the same random numbers.
# 
# Part 2: What does the average tell us?
#   Let's start with warehouse workers.

mean(warehouse)
median(warehouse)
sd(warehouse)
 
hist(
  warehouse,
  breaks = 30,
  col = "lightblue",
  main = "Warehouse worker compensation",
  xlab = "Annual compensation ($)"
)
# Report:
# 
# The mean, median, and standard deviation of warehouse worker compensation.
# Your histogram.
# A brief description of the distribution's shape.
# Now add delivery drivers:
  
  workers <- c(warehouse, delivery)

mean(workers)
median(workers)
sd(workers)

hist(
  workers,
  breaks = 30,
  col = "lightblue",
  main = "Warehouse and delivery compensation",
  xlab = "Annual compensation ($)"
)
# Question: How did adding delivery drivers change the mean, median, and distribution?
#   
#   Part 3: Let's hire some more people!
# Now add operations managers, software engineers, and senior management.

employees <- c(
  warehouse,
  delivery,
  operations,
  software,
  management
)
 
mean(employees)
median(employees)
sd(employees)
 
hist(
  employees,
  breaks = 50,
  col = "lightblue",
  main = "Employee compensation",
  xlab = "Annual compensation ($)"
)
# Report:
# 
# The mean and median.
# Your histogram.
# How the distribution has changed.
# Now include the executives and Bezos.

everyone <- c(employees, executives, bezos)
 
mean(everyone)
median(everyone)
sd(everyone)
 
hist(
  everyone,
  breaks = 50,
  col = "lightblue",
  main = "Everyone at our hypothetical Amazon",
  xlab = "Annual compensation ($)"
)
# Report:
# 
# The overall mean, median, and standard deviation.
# Your histogram.
# How the addition of executives affected the distribution.
# Think about it
# You have just accepted a job as a warehouse worker.
# 
# Which of the statistics you've calculated would be most useful for predicting your compensation? Why?
#   
#   Answer in approximately 100 words.

# Challenge: What About Bezos?
#   So far, we've included Jeff Bezos's reported annual compensation of approximately $1.68 million.
# 
# However, this figure is very different from his personal wealth.
# 
# Amazon's 2025 compensation disclosures report Bezos's salary as $81,840, with additional compensation bringing his reported total to $1,681,840. This does not include the appreciation of his existing Amazon shareholdings. [proxyanalyst.com]Links to an external site.
# 
# Part A: What if we included stock-related wealth?
#   For this hypothetical exercise, imagine Bezos received $10 billion in additional stock-related income during the year.
# 
# This is an invented scenario, not a claim about his actual compensation.
# 
# Change his compensation:
  
  bezos_stock <- 10000000000

everyone_stock <- c(
  employees,
  executives,
  bezos_stock
)

mean(everyone_stock)
median(everyone_stock)
sd(everyone_stock)
# Create a new histogram:
  
  hist(
    everyone_stock,
    breaks = 50,
    col = "lightblue",
    main = "Employee compensation with hypothetical stock income",
    xlab = "Annual compensation ($)"
  )

# Part B: What happened?
#   Report:
#   
#   The new mean, median, and standard deviation.
# Your histogram.
# How the mean and median changed compared with the original workforce.
# Part C: Reflection
# Does including Bezos's hypothetical stock income make our estimate of average employee compensation more accurate or more misleading?
# 
# Consider:
# 
# What population are we trying to describe?
# What exactly are we measuring?
# Does the mean adequately represent the experience of most employees?
# Is stock appreciation equivalent to annual employment compensation?
# Could the mean be mathematically correct but scientifically unhelpful?
# Write approximately 150 words.
  

  
  
#############################
#Activity 2: Do I Have a Temperature?
  
# Generate hypothetical body temperature data
  
set.seed(42)
  
temperature <- rnorm(
    n = 1000,
    mean = 98.0,
    sd = 0.6
)
# As in Activity 1, rnorm() generates observations from a normal distribution.
  
#  Describe the population
mean(temperature)
median(temperature)
sd(temperature)
range(temperature)
  
hist(
   temperature,
   breaks = 25,
  col = "lightblue",
  main = "Human body temperature",
  xlab = "Body temperature (°F)"
)
  # Report:
  #   
  #   The mean, median, standard deviation, and range.
  # Your histogram.
  # A brief description of the distribution's shape.

# Part 2: Is 98.6°F normal?
# Let's investigate where the traditional reference value falls within our hypothetical population.
#   
#   First, calculate the proportion of individuals with temperatures above 98.6°F.
#   
mean(temperature > 98.6)

# Now calculate the proportion with temperatures below 97.5°F.
  
  mean(temperature < 97.5)

# Remember that R treats logical values (TRUE and FALSE) as 1 and 0 when calculating a mean.
  
  # Therefore, mean(temperature > 98.6) gives us the proportion of observations above that threshold.
  # 
  # Visualize the reference value
  
  hist(
    temperature,
    breaks = 25,
    col = "lightblue",
    main = "Is 98.6°F normal?",
    xlab = "Body temperature (°F)"
  )
  
  abline(
    v = 98.6,
    col = "red",
    lwd = 3,
    lty = 2
  )
#   The function abline() adds a vertical reference line to our histogram.
#   
#   Report:
#     
#     The proportion of individuals above 98.6°F.
#   The proportion below 97.5°F.
#   Your histogram with the reference line.
#   Question: Based on this distribution, would you consider 98.6°F an unusual temperature? Explain your reasoning.
#   
#   Part 3: What if different populations have different temperatures?
#     Now imagine that we've sampled two populations with slightly different average body temperatures.
# 
# We'll generate 500 observations for each.
#   
#   Population	Number of individuals	Mean temperature	Standard deviation
#   Population A	500	97.6°F	0.5°F
#   Population B	500	98.4°F	0.5°F
#   These populations are entirely hypothetical. We're using them to investigate how population structure affects statistical summaries.

# Generate the data
set.seed(42)
 
population_A <- rnorm(
  500,
  mean = 97.6,
  sd = 0.5
)
 
population_B <- rnorm(
  500,
  mean = 98.4,
  sd = 0.5
)
# Calculate the descriptive statistics for each population:

mean(population_A)
median(population_A)
sd(population_A)
 
mean(population_B)
median(population_B)
sd(population_B)

# Compare the distributions
hist(
  population_A,
  breaks = 20,
  col = "lightblue",
  main = "Population A",
  xlab = "Body temperature (°F)",
  xlim = c(96, 100)
)
 
hist(
  population_B,
  breaks = 20,
  col = "lightgreen",
  main = "Population B",
  xlab = "Body temperature (°F)",
  xlim = c(96, 100)
)
# Notice that we've used the same x-axis limits for both plots, making their distributions easier to compare.
# 
# Now combine the observations:
#   
  combined_temperature <- c(population_A, population_B)

mean(combined_temperature)
median(combined_temperature)
sd(combined_temperature)

hist(
  combined_temperature,
  breaks = 25,
  col = "lightblue",
  main = "Combined population",
  xlab = "Body temperature (°F)"
)

# Report:
#   
#   The mean and standard deviation of each population.
# The mean and standard deviation of the combined population.
# Your three histograms.
# Think about it
# If someone has a body temperature of 98.6°F, does that observation mean the same thing in Population A as it does in Population B?
#   
#   Explain how the population used for comparison influences whether an observation appears typical or unusual.
# 
# Answer in approximately 100 words.
# 
# Challenge: Has Normal Changed?
#   The familiar 98.6°F reference value dates to nineteenth-century research. But modern studies suggest that average human body temperature may have changed over time.
# 
# Read:
#   
#   Protsiv et al. (2020). Decreasing human body temperature in the United States since the Industrial Revolution. eLife, 9:e49555.
# 
# https://doi.org/10.7554/eLife.49555
# 
# The researchers analyzed body-temperature measurements from three historical cohorts and found evidence that average body temperature declined by approximately 0.03°C per birth decade, after accounting for several other variables. [cdn.elifes...iences.org]Links to an external site.
# 
# Part A: What did the researchers find?
#   Examine the paper's figures and results.
# 
# Report:
# 
# What populations were included in the study?
# What happened to average body temperature over time?
# What other variables did the researchers consider when analyzing temperature differences?
# Part B: Why might populations differ?
# The researchers also examined variation associated with demographic characteristics, including sex and race.
# 
# Reflection question:
# 
# What are some possible explanations for differences in body-temperature patterns among demographic groups?
# 
# Consider:
# 
# Biological and physiological variation.
# Historical and environmental conditions.
# Differences in sampling and measurement, including sample size.
# Other variables associated with demographic categories.
# Why should we be cautious about assuming that observed differences between groups reflect meaningful biological differences?
# 
# Write approximately 150–200 words.





##############
# Activity 3: There's one in every population.
# image.pngMatt is a graduate student studying deer feeding preferences. I'm on his graduate committee, and I've asked him to investigate a question of considerable personal importance:
# 
# Will my prized Heuchera collection survive the summer?
# 
# Garden centers regularly label plants as deer-resistant, and Heucheras are often described this way. But what does deer-resistant actually mean? Do deer universally avoid these plants? Do most deer dislike them? Or are they simply less appealing than other options?
# 
# To investigate, Matt designs a feeding preference experiment. He offers individual deer samples of five common garden plants and observes their responses. Rather than asking deer to complete a survey (a notoriously difficult population to recruit), Matt develops a yumminess scale based on observable feeding behaviors.
# 
#  
# 
# Yumminess score	Observed behavior
# 0	Refuses to approach or investigate the plant
# 2	Investigates the plant but does not eat it
# 4	Takes a few bites, then loses interest
# 6	Eats a moderate amount without much enthusiasm
# 8	Readily consumes most of the offered plant
# 10	Immediately consumes the entire offering and searches for more
# Intermediate scores represent behaviors falling between these descriptions.
# 
# Matt tests 100 deer, offering each deer the same five plant species under standardized conditions (This is a very time consuming side quest to be sent on by a rogue committee member . He records a yumminess score for each deer–plant combination.
# 
# (For our hypothetical experiment, we'll assume that the scores are reasonably consistent measures of feeding preference and that the deer were sampled independently.)
# 
# Matt then proposes a simple classification rule:
#   
#   Plants with a mean yumminess score below 4 will be classified as deer-resistant.
# 
# Part 1: What does deer-resistant actually mean?
#   Matt summarizes his findings by plotting the distribution of yumminess scores for each plant.
# 
# Examine the figure provided above and answer the following questions:
#   
#   Which plants would Matt classify as deer-resistant under his proposed rule?
#   Which plant has the most consistent ratings among individual deer? How can you tell?
#   Which plant has the greatest variability in ratings?
#   Could an individual deer find a deer-resistant plant delicious? What does the figure tell you about that possibility?
#   Based on these results, how confident should I be that my prized Heuchera collection will survive the summer?
#   Crudely drawn deer  "derp deer" by Magnus Force, available at https://drawception.com/game/BbEqQEdpyD/skinny-deer/#panel-38783789
#   Part 2: But what about the weird deer?
#   Of course, averages don't tell us everything about individual preferences. We all know someone whose tastes are a little unusual. Maybe it's your cousin who can't get enough of the hottest hot wings on the menu, while everyone else at the table is wondering whether they're actually edible. Some individuals develop a taste for things that most of the population would rather avoid.
# 
# Deer are no exception. Somewhere out there is Steve, a deer who has apparently decided that Heucheras are the finest thing growing in my garden.
# 
# Matt's research suggests that Heucheras have a mean yumminess rating of 3, with a standard deviation of 1.5. That puts them comfortably below our deer-resistance cutoff of 4.
# 
# But how unusual is Steve, really? And how long can I expect my Heucheras to survive before someone like him discovers them?
# 
# Let's find out.
# 
# A. Simulate Heuchera preferences
# First, simulate yumminess scores for 1,000 hypothetical deer.
# 
# We've used rnorm() before, so you should be getting familiar with it.

set.seed(42)
 
heuchera <- rnorm(
  n = 1000,
  mean = 3,
  sd = 1.5
)
# Create a histogram of your simulated scores.
# 
# Remember, you can use:

hist(heuchera,
     breaks = 20,
     col = "lightblue",
     main = "Heuchera palatability",
     xlab = "Yumminess"
)
 
# You'll need to supply the data and appropriate labels.
# 
# Report:
#   
#   Your histogram.
# The mean and standard deviation of your simulated population.
# How closely your simulated values match Matt's proposed distribution.
# For now, we'll use a normal distribution even though our behavioral rating scale is bounded between 0 and 10.
# 
# B. How many deer actually like Heucheras?
#   Our classification rule says that plants with a mean yumminess rating below 4 are deer-resistant.
# 
# But individual deer might have very different opinions. If we assume 5 means completely neutral yumminess, any score >5 implies they like it.
# 
# Let's figure out how many deer in our simulated population give Heucheras a score of 5 or greater.
# 
# In R, we can use inequalities to identify observations that meet a particular condition:

# Let's make a little example dataset
numbers <- c(1, 3, 5, 7, 9, 11)

# Which numbers are greater than 5?
numbers > 5

# How many numbers are greater than 5?
sum(numbers > 5)

# What proportion of numbers are greater than 5?
mean(numbers > 5)
# R treats TRUE as 1 and FALSE as 0 when calculating sums and means.

# Remember these operators:
#   
#   > greater than
# < less than
# >= greater than or equal to
# <= less than or equal to
# == equal to
# Using your simulated heuchera dataset, calculate:
#   
#   How many deer give Heucheras a yumminess score of 5 or greater?
#   What proportion of the population does this represent?
#   Report both values.
# 
# C. How many deer REALLY like Heucheras?
#   Matt's behavioral scale describes a score of 8 or greater as enthusiastic consumption.
# 
# Let's call deer meeting this threshold Steve-like.
# 
# Using your simulated data, calculate:
#   
#   The proportion of deer with a yumminess score of 8 or greater.
# The number of Steve-like deer in your simulated population.
# Think about it: If your simulation contains no Steve-like deer, does that mean they cannot exist?
#   
#   Try increasing the simulated population from 1,000 to 10,000 or even 100,000 deer.
# 
# Does your estimate become more informative?
#   
#   D. When will Steve visit my garden?
#   Now for the important question.
# 
# Suppose three deer pass through my yard every night. Each deer is randomly selected from the population, and their feeding preferences are independent of one another.
# 
# We're going to figure out how likely it is that at least one Steve-like deer (yumminess score ≥ 8) visits my garden over the summer.
# 
# Step 1: What's the probability of encountering Steve?
#   In Part C, you estimated the proportion of deer with a yumminess score of 8 or greater.
# 
# Let's call this probability p_steve.
# 
# If you haven't already, you can use the function pnorm() to calculate this probability directly from our theoretical normal distribution.
# 
# For example:
#   
  # What proportion of a normal distribution
  # with mean 50 and SD 10 is greater than 70?
  
  pnorm(70, mean = 50, sd = 10, lower.tail = FALSE)
  
  p_steve<-pnorm(8, mean = 3, sd = 1.5, lower.tail = FALSE)
  
# Now adapt that code to calculate p_steve using Matt's Heuchera distribution.
# 
# Step 2: What's the probability of NOT encountering Steve?
#   Sometimes it's easier to calculate the probability of something not happening. This translates to "How likely are my Heuchera to be safe?"
# 
# If the probability of encountering a Steve-like deer is p_steve, then:
# 
# In R:
# 
 p_not_steve <- 1 - p_steve
 p_not_steve_pernight<-(p_not_steve)^3
#  
# Step 3: What if three deer visit tonight?
# If deer visits are independent, we can multiply their probabilities together.
# 
# For example, if each deer had a 20% probability of being Steve-like, the probability that none of three visiting deer are Steve-like is:
# 
# (1 - 0.20)^3
#  
# And the probability that at least one is Steve-like is:
# 
# 1 - (1 - 0.20)^3
# This is called the complement rule. We calculate the probability that something doesn't happen, then subtract it from 1.
# 
# Your turn: Adapt this calculation using your actual p_steve.
# 
# Step 4: What happens over multiple nights?
#   Three deer visit each night.
# 
# After 10 nights, that's 30 deer visits. After 30 nights, that's 90 visits.
# 
# Assuming all visits are independent, the probability that none of those deer are Steve-like is:
#   
#   where 
# is the number of nights.
# 
# Therefore:
  # 
  # Let's use R to calculate this over an entire year.

# Number of nights
nights <- 1:365
 
# Probability of at least one Steve
# Replace the question marks with the appropriate calculation
 
probability <- 1 - (p_not_steve_pernight)^nights
 
# Plot the results
plot(
  nights,
  probability,
  type = "l",
  lwd = 2,
  col = "darkgreen",
  xlab = "Nights elapsed",
  ylab = "Probability of at least one Steve",
  main = "How long until Steve finds my garden?")
# Hint: Think about how many deer visits occur after X nights.
# 
# Step 5: When should I start worrying?
# Let's identify when the probability of encountering at least one Steve exceeds 50%.
# 
# Here's an example of how to find the first value in a sequence that meets a condition:

# Example
values <- c(0.1, 0.3, 0.45, 0.6, 0.8)
 
# Find the position of the first value above 0.5
which(values > 0.5)[1]
# Now adapt this approach to your probability vector.
# 
# Report:
# 
# The probability of encountering at least one Steve on a single night.
# Your plot showing cumulative probability over 365 nights.
# The first night when the probability exceeds 50%.
# The probability of encountering at least one Steve over a 90-day summer.
# Step 6: What does this actually tell us?
# Reflection question:
# 
# Does the night when the probability exceeds 50% tell us when Steve will actually arrive?
# 
# What assumptions have we made about deer behavior, independence, and the relationship between yumminess scores and actual garden damage?
# 
# Based on Matt's research, how confident should I be that my prized Heuchera collection will survive the summer?
#   
#   Answer in approximately 100–150 words.