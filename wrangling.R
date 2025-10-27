library(tidyverse)
df <- read_csv("game.csv")

eastern <- c("CHI", "PHI", "CHA", "MIA", "NYK", "CLE", "MIL",
              "DET", "TOR", "ATL", "ORL", "WAS", "BOS", "IND", "BKN")

western <- c("SAS", "OKC", "GSW", "LAL", "MEM", "LAC", "MIN", "UTA",
              "DEN", "PHX", "SAC", "POR", "DAL", "HOU", "NOP")

df <- df |> 
  select(team_abbreviation_away, team_abbreviation_home, wl_home, game_date, season_type)
df <- df |> 
  filter(game_date >= as.POSIXct("2020-12-22"),
         game_date <= as.POSIXct("2023-6-12"),
         season_type == "Regular Season")


write_csv(df, "games_cleaned.csv")



df_test <- df |> 
  mutate(home_conf = ifelse(team_abbreviation_home %in% eastern, "E", "W"),
         away_conf = ifelse(team_abbreviation_away %in% eastern, "E", "W"))

df_test <- df_test |> 
  filter(home_conf != away_conf)

df_test <- df_test |> 
  mutate(winning_conference = ifelse((home_conf == "W" & wl_home == "W") | (home_conf == "E" & wl_home == "L"), "W", "E")) |> 
  select(-season_type)

write_csv(df_test, "games_cleaned.csv")