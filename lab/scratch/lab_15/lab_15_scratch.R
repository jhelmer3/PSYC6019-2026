
library(tidyverse)
library(palmerpenguins)

penguins_cleaned <- penguins |>
  drop_na(body_mass_g, species, bill_depth_mm) |>
  mutate(
    bill_depth_centered = bill_depth_mm - mean(bill_depth_mm),
    bill_length_centered = bill_length_mm - mean(bill_length_mm)
  )

penguins_cleaned$bill_depth_centered |> mean()

m <- lm(body_mass_g ~ species * bill_depth_centered, data = penguins_cleaned)
summary(m)
ggeffects::ggpredict(
  m,
  terms = c("bill_depth_centered", "species")
) |>
  plot() +
  geom_point(
    data = penguins_cleaned,
    aes(y = body_mass_g, x = bill_depth_centered, color = species),
    inherit.aes = FALSE
  )


m_cont <- lm(body_mass_g ~ bill_length_centered * bill_depth_centered, 
             data = penguins_cleaned)
summary(m_cont)
ggeffects::ggpredict(
  m_cont,
  terms = c("bill_depth_centered", "bill_length_centered")
) |>
  plot() +
  geom_point(
    data = penguins_cleaned,
    aes(x = bill_depth_centered, y = body_mass_g),
    inherit.aes = FALSE
  )


predictions <- ggeffects::ggpredict(
  m_cont,
  terms = c("bill_depth_centered", "bill_length_centered")
) |>
  as_tibble() |>
  rename(
    bill_depth_centered = x,
    bill_length_centered = group
  ) |>
  mutate(
    bill_length_centered = bill_length_centered |>
      as.character() |>
      as.numeric()
  )


predictions |>
  ggplot(
    aes(
      x = bill_depth_centered,
      y = predicted, 
      color = bill_length_centered,
      group = bill_length_centered,
      fill = bill_length_centered
    )
  ) +
  geom_line() +
  geom_ribbon(aes(ymin = conf.low, ymax = conf.high),
              alpha = 0.3, color = NA) +
  geom_point(
    data = penguins_cleaned,
    aes(y = body_mass_g)
  ) +
  scale_color_viridis_c(
    aesthetics = c("color", "fill")
  ) +
  theme_classic()


m_big <- lm(body_mass_g ~ bill_length_centered * bill_depth_centered * species, 
             data = penguins_cleaned)
summary(m_big)

predictions <- ggeffects::ggpredict(
  m_big,
  terms = c("bill_depth_centered", "bill_length_centered", "species")
) |>
  as_tibble() |>
  rename(
    bill_depth_centered = x,
    bill_length_centered = group,
    species = facet
  ) |>
  mutate(
    bill_length_centered = bill_length_centered |>
      as.character() |>
      as.numeric()
  )


predictions |>
  ggplot(
    aes(
      x = bill_depth_centered,
      y = predicted, 
      color = bill_length_centered,
      group = bill_length_centered,
      fill = bill_length_centered
    )
  ) +
  geom_line() +
  geom_ribbon(aes(ymin = conf.low, ymax = conf.high),
              alpha = 0.3, color = NA) +
  geom_point(
    data = penguins_cleaned,
    aes(y = body_mass_g)
  ) +
  scale_color_viridis_c(
    aesthetics = c("color", "fill")
  ) +
  facet_wrap("species") +
  theme_classic()


penguins_cleaned |>
  mutate(id = row_number(),
         .before = everything()) |>
  slice_sample(n = nrow(penguins_cleaned), 
               replace = TRUE)



## mediation

gift_data <- read_csv(here::here("lab_15", "gift_wrapping_data.csv"))

gift_data$perceived_thoughtfulness |> unique()

coding_key_thoughtfulness <- tribble(
  ~old, ~new,
  "Not at all thoughtful", 1,
  "Slightly thoughtful", 2,
  "Somewhat thoughtful", 3,
  "Moderately thoughtful", 4,
  "Very thoughtful", 5,
  "Extremely thoughtful", 6,
  "Completely thoughtful", 7
)
coding_key_happiness <- tribble(
  ~old, ~new,
  "Extremely unhappy", 1,
  "Moderately unhappy", 2,
  "Slightly unhappy", 3,
  "Neither happy nor unhappy", 4,
  "Slightly happy", 5,
  "Moderately happy", 6,
  "Extremely happy", 7
)


gift_data_cleaned <- gift_data |>
  mutate(
    perceived_thoughtfulness = recode_values(
      perceived_thoughtfulness,
      from = coding_key_thoughtfulness$old,
      to = coding_key_thoughtfulness$new
    ),
    receiver_happiness = recode_values(
      receiver_happiness,
      from = coding_key_happiness$old,
      to = coding_key_happiness$new
    ),
    effort_centered = giver_wrapping_effort - mean(giver_wrapping_effort)
  )


lm_xm <- lm(
  perceived_thoughtfulness ~ giver_wrapping_effort,
  data = gift_data_cleaned
)
lm_xmy <- lm(
  receiver_happiness ~ giver_wrapping_effort + perceived_thoughtfulness,
  data = gift_data_cleaned
)


mediation_model <- mediation::mediate(
  model.m = lm_xm,
  model.y = lm_xmy,
  boot = TRUE,
  mediator = "perceived_thoughtfulness",
  treat = "giver_wrapping_effort"
)
summary(mediation_model)


## logistic 

probs <- c(0, 0.01, 0.3, 0.5, 0.7, 0.99, 1)

odds <- probs / (1 - probs)
odds

log_odds <- log(odds)
log_odds


glm_gift <- glm(
  large_gift ~ effort_centered,
  data = gift_data_cleaned,
  family = "binomial"
)
summary(glm_gift)

ggeffects::ggpredict(
  glm_gift,
  terms = "effort_centered"
) |>
  plot()





























