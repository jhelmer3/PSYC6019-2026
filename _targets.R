
library(targets)
library(tarchetypes)

tar_option_set(
  packages = c("tidyverse", "quarto")
)

tar_config_set(
  as_job = T
)

tar_source("lab/R")

list(
  ## main pages
  # tar_quarto(index, "index.qmd"),
  # tar_quarto(syllabus, "syllabus.qmd"),
  # tar_quarto(extra_credit, "extra-credit.qmd"),
  
  ## lab index page
  tar_quarto(lab_index, "lab/lab-index.qmd"),
  
  ## lab 15
  tar_target(gift_wrapping_data, make_gift_wrapping_data()),
  tar_file(gift_wrapping_data_file,
           write.csv(gift_wrapping_data, "lab/data/lab_15/gift_wrapping_data.csv", row.names = F)),
  
  
  tar_target(lab_15_slides_qmd, 
             "lab/slides/lab_15.qmd", 
             format = "file"),
  tar_target(lab_15_slides, {
    gift_wrapping_data_file
    quarto::quarto_render(lab_15_slides_qmd, quiet = F)
    qmd_out(lab_15_slides_qmd)
  }, format = "file"),
  
  tar_target(lab_15_activity_key_qmd,
             "lab/activities/activity-keys/lab_15_activity_key.qmd",
             format = "file"),
  tar_target(lab_15_activity_key, {
    quarto::quarto_render(lab_15_activity_key_qmd)
    qmd_out(lab_15_activity_key_qmd)
  }, format = "file"),
  
  ## lab 14
  tar_target(lab_14_slides_qmd, 
             "lab/slides/lab_14.qmd", 
             format = "file"),
  tar_target(lab_14_slides, {
    quarto::quarto_render(lab_14_slides_qmd, quiet = F)
    qmd_out(lab_14_slides_qmd)
  }, format = "file"),
  
  
  ## lab 13
  tar_target(lab_13_slides_qmd, 
             "lab/slides/lab_13.qmd", 
             format = "file"),
  tar_target(lab_13_slides, {
    quarto::quarto_render(lab_13_slides_qmd, quiet = F)
    qmd_out(lab_13_slides_qmd)
  }, format = "file"),
  
  tar_target(lab_13_activity_key_qmd,
             "lab/activities/activity-keys/lab_13_activity_key.qmd",
             format = "file"),
  tar_target(lab_13_activity_key, {
    quarto::quarto_render(lab_13_activity_key_qmd)
    qmd_out(lab_13_activity_key_qmd)
  }, format = "file"),
  
  
  ## lab 12
  tar_target(lab_12_slides_qmd, 
             "lab/slides/lab_12.qmd", 
             format = "file"),
  tar_target(lab_12_slides, {
    quarto::quarto_render(lab_12_slides_qmd, quiet = F)
    qmd_out(lab_12_slides_qmd)
  }, format = "file"),
  
  tar_target(lab_12_activity_key_qmd,
             "lab/activities/activity-keys/lab_12_activity_key.qmd",
             format = "file"),
  tar_target(lab_12_activity_key, {
    quarto::quarto_render(lab_12_activity_key_qmd)
    qmd_out(lab_12_activity_key_qmd)
  }, format = "file") #,
  
  # ## lab 11
  # tar_target(chick_week_data, make_chick_week_data()),
  # tar_file(chick_week_data_file, 
  #          write.csv(chick_week_data, "lab/data/lab_11/chick_week_data.csv", row.names = F)),
  # 
  # tar_target(lab_11_slides_qmd, 
  #            "lab/slides/lab_11.qmd", 
  #            format = "file"),
  # tar_target(lab_11_slides, {
  #   chick_week_data
  #   quarto::quarto_render(lab_11_slides_qmd, quiet = F)
  #   qmd_out(lab_11_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_11_activity_key_qmd,
  #            "lab/activities/activity-keys/lab_11_activity_key.qmd",
  #            format = "file"),
  # tar_target(lab_11_activity_key, {
  #   pixarfilms_data_file
  #   quarto::quarto_render(lab_11_activity_key_qmd)
  #   qmd_out(lab_11_activity_key_qmd)
  # }, format = "file"),
  # 
  # # tar_target(lab_11_activity_key_qmd,
  # #            "lab/activities/activity-keys/lab_11_activity_key.qmd",
  # #            format = "file"),
  # # tar_target(lab_11_activity_key, {
  # #   pumpkin_prices_data_file
  # #   quarto::quarto_render(lab_11_activity_key_qmd)
  # #   qmd_out(lab_11_activity_key_qmd)
  # # }, format = "file"),
  # 
  # 
  # ## lab 10
  # tar_target(lab_10_slides_qmd,
  #            "lab/slides/lab_10.qmd",
  #            format = "file"),
  # tar_target(lab_10_slides, {
  #   quarto::quarto_render(lab_10_slides_qmd, quiet = F)
  #   qmd_out(lab_10_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(pixarfilms_data, make_pixarfilms_data()),
  # tar_file(pixarfilms_data_file,
  #          write.csv(pixarfilms_data, "lab/data/lab_10/pixarfilms_data.csv", row.names = F)),
  # 
  # tar_target(lab_10_activity_key_qmd,
  #            "lab/activities/activity-keys/lab_10_activity_key.qmd",
  #            format = "file"),
  # tar_target(lab_10_activity_key, {
  #   pixarfilms_data_file
  #   quarto::quarto_render(lab_10_activity_key_qmd)
  #   qmd_out(lab_10_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 09
  # tar_target(lab_09_slides_qmd, 
  #            "lab/slides/lab_09.qmd", 
  #            format = "file"),
  # tar_target(lab_09_slides, {
  #   quarto::quarto_render(lab_09_slides_qmd, quiet = F)
  #   qmd_out(lab_09_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_09_activity_key_qmd,
  #            "lab/activities/activity-keys/lab_09_activity_key.qmd",
  #            format = "file"),
  # tar_target(lab_09_activity_key, {
  #   quarto::quarto_render(lab_09_activity_key_qmd)
  #   qmd_out(lab_09_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 08
  # tar_target(lab_08_slides_qmd, 
  #            "lab/slides/lab_08.qmd", 
  #            format = "file"),
  # tar_target(lab_08_slides, {
  #   quarto::quarto_render(lab_08_slides_qmd, quiet = F)
  #   qmd_out(lab_08_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_08_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_08_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_08_activity_key, {
  #   quarto::quarto_render(lab_08_activity_key_qmd)
  #   qmd_out(lab_08_activity_key_qmd)
  # }, format = "file")#,
  
  # ## lab 07
  # tar_target(where_ffmpeg, Sys.which("ffmpeg")),
  # tar_file(posterior_samples_plt, plt_posterior_samples(), packages = c("tidyverse", "gganimate", "av")),
  # 
  # tar_target(pumpkin_prices_data, make_pumpkin_prices_data()),
  # tar_file(pumpkin_prices_data_file, 
  #          write.csv(pumpkin_prices_data, "lab/data/lab_07/pumpkin_prices_data.csv", row.names = F)),
  # 
  # tar_target(lab_07_slides_qmd, 
  #            "lab/slides/lab_07.qmd", 
  #            format = "file"),
  # tar_target(lab_07_slides, {
  #   posterior_samples_plt
  #   quarto::quarto_render(lab_07_slides_qmd, quiet = F)
  #   qmd_out(lab_07_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_07_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_07_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_07_activity_key, {
  #   pumpkin_prices_data_file
  #   quarto::quarto_render(lab_07_activity_key_qmd)
  #   qmd_out(lab_07_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 06
  # tar_target(chick_data, make_chick_data()),
  # tar_file(chick_data_file, 
  #          write.csv(chick_data, "lab/data/lab_06/chick_data.csv", row.names = F)),
  # tar_target(lab_06_slides_qmd, 
  #            "lab/slides/lab_06.qmd", 
  #            format = "file"),
  # tar_target(lab_06_slides, {
  #   chick_data_file
  #   quarto::quarto_render(lab_06_slides_qmd, quiet = F)
  #   qmd_out(lab_06_slides_qmd)
  # }, format = "file"),
  # tar_target(lab_06_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_06_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_06_activity_key, {
  #   quarto::quarto_render(lab_06_activity_key_qmd)
  #   qmd_out(lab_06_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 05
  # tar_target(ice_cream_sales_data, make_ice_cream_sales_data()),
  # tar_target(ice_cream_sales_data_file, 
  #            write.csv(ice_cream_sales_data, "lab/data/lab_05/ice_cream_sales_data.csv", row.names = F),
  #            format = "file"),
  # tar_target(lab_05_slides_qmd, 
  #            "lab/slides/lab_05.qmd", 
  #            format = "file"),
  # tar_target(lab_05_slides, {
  #   ice_cream_sales_data_file
  #   quarto::quarto_render(lab_05_slides_qmd, quiet = F)
  #   qmd_out(lab_05_slides_qmd)
  # }, format = "file"),
  # 
  # ## lab 04
  # tar_target(major_data, make_major_data()),
  # tar_target(major_data_file, 
  #            write.csv(major_data, "lab/data/lab_04/major_data.csv", row.names = F),
  #            format = "file"),
  # tar_target(leaves_data, make_leaves_data()),
  # tar_target(leaves_data_file, 
  #            write.csv(leaves_data, "lab/data/lab_04/leaves.csv", row.names = F)),
  # 
  # tar_target(lab_04_slides_qmd, 
  #            "lab/slides/lab_04.qmd", 
  #            format = "file"),
  # tar_target(lab_04_slides, {
  #   major_data
  #   ice_cream_sales_data_file
  #   quarto::quarto_render(lab_04_slides_qmd)
  #   qmd_out(lab_04_slides_qmd)
  # }, format = "file"),
  # tar_target(lab_04_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_04_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_04_activity_key, {
  #   leaves_data_file
  #   quarto::quarto_render(lab_04_activity_key_qmd)
  #   qmd_out(lab_04_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 03
  # 
  # tar_target(lab_03_slides_qmd,
  #            "lab/slides/lab_03.qmd",
  #            format = "file"),
  # tar_target(lab_03_slides, {
  #   world_cup_player_stats_file
  #   quarto::quarto_render(lab_03_slides_qmd)
  #   qmd_out(lab_03_slides_qmd)
  # }, format = "file"),
  # tar_target(lab_03_activity_key_qmd,
  #            "lab/activities/activity-keys/lab_03_activity_key.qmd",
  #            format = "file"),
  # tar_target(lab_03_activity_key, {
  #   quarto::quarto_render(lab_03_activity_key_qmd)
  #   qmd_out(lab_03_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 02
  # tar_target(world_cup_player_stats_file, "lab/raw-data/world_cup_player_stats.csv", format = "file"),
  # tar_target(world_cup_teams_file, "lab/raw-data/world_cup_teams.csv", format = "file"),
  # tar_target(world_cup_player_stats_full, read.csv(world_cup_player_stats_file)),
  # tar_target(world_cup_teams_full, read.csv(world_cup_teams_file)),
  # tar_target(player_stats, 
  #            clean_world_cup_player_stats(world_cup_player_stats_full, world_cup_teams_full)),
  # tar_target(player_stats_csv, 
  #            write.csv(player_stats, "lab/data/lab_02/world_cup_player_stats.csv", row.names = F),
  #            format = "file"),
  # 
  # tar_target(lab_02_slides_qmd, 
  #            "lab/slides/lab_02.qmd", 
  #            format = "file"),
  # tar_target(lab_02_slides, {
  #   player_stats_csv
  #   quarto::quarto_render(lab_02_slides_qmd, quiet = F)
  #   qmd_out(lab_02_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_02_activity_qmd, 
  #            "lab/activities/lab_02_activity.qmd", 
  #            format = "file"),
  # tar_target(lab_02_activity, {
  #   quarto::quarto_render(lab_02_activity_qmd)
  #   qmd_out(lab_02_activity_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_02_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_02_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_02_activity_key, {
  #   quarto::quarto_render(lab_02_activity_key_qmd)
  #   qmd_out(lab_02_activity_key_qmd)
  # }, format = "file"),
  # 
  # ## lab 01
  # tar_target(lab_01_slides_qmd, 
  #            "lab/slides/lab_01.qmd", 
  #            format = "file"),
  # tar_target(lab_01_slides, {
  #   quarto::quarto_render(lab_01_slides_qmd)
  #   qmd_out(lab_01_slides_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_01_activity_qmd, 
  #            "lab/activities/lab_01_activity.qmd", 
  #            format = "file"),
  # tar_target(lab_01_activity, {
  #   quarto::quarto_render(lab_01_activity_qmd)
  #   qmd_out(lab_01_activity_qmd)
  # }, format = "file"),
  # 
  # tar_target(lab_01_activity_key_qmd, 
  #            "lab/activities/activity-keys/lab_01_activity_key.qmd", 
  #            format = "file"),
  # tar_target(lab_01_activity_key, {
  #   quarto::quarto_render(lab_01_activity_key_qmd)
  #   qmd_out(lab_01_activity_key_qmd)
  # }, format = "file")

)
