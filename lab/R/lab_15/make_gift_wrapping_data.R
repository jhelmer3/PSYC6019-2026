
make_gift_wrapping_data <- function(n_observations = 100) {
  
  n_observations <- n_observations
  
  tibble(
    id = 1:n_observations,
    giver_wrapping_effort_latent = rnorm(n_observations),
    perceived_thoughtfulness_latent = rnorm(n_observations, 3 * giver_wrapping_effort_latent),
    receiver_happiness_latent = rnorm(n_observations, 2 * perceived_thoughtfulness_latent +
                                        0.25 * giver_wrapping_effort_latent),
    large_gift = rbinom(n_observations, size = 1, prob = plogis(2 * giver_wrapping_effort_latent)),
    
    giver_wrapping_effort = cut_interval(
      giver_wrapping_effort_latent, 
      n = 10,
      labels = as.character(1:10)
    ),
    perceived_thoughtfulness = cut_interval(
      perceived_thoughtfulness_latent, 
      n = 7,
      labels = c(
        "Not at all thoughtful",
        "Slightly thoughtful",
        "Somewhat thoughtful",
        "Moderately thoughtful",
        "Very thoughtful",
        "Extremely thoughtful",
        "Completely thoughtful"
      )
    ),
    receiver_happiness = cut_interval(
      receiver_happiness_latent, 
      n = 7,
      labels = c(
        "Extremely unhappy",
        "Moderately unhappy",
        "Slightly unhappy",
        "Neither happy nor unhappy",
        "Slightly happy",
        "Moderately happy",
        "Extremely happy"
      )
    )
  ) |>
    select(
      id, giver_wrapping_effort, perceived_thoughtfulness, receiver_happiness, large_gift
    )
}

# make_gift_wrapping_data()
  # lm(receiver_happiness ~ giver_wrapping_effort , data = _) |>
  # summary()
