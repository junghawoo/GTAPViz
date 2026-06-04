library(GTAPViz)
solution.file <- "/solution_dir"
sl4_files <- list.files(solution.file, pattern = "\\.sl4$", full.names = FALSE)
if (length(sl4_files) == 0) {
  stop("No .sl4 file found in /solution_dir")
}
experiment <- tools::file_path_sans_ext(sl4_files[1])
auto_gtap_data(
  experiment=experiment,
  input_path=solution.file,
  output_path=solution.file,
  sl4_suffix="",
  har_suffix="",
  process_sl4_vars=NULL,
  process_har_vars=FALSE,
  mapping_info="GTAPv7",
  sl4_mapping_info=NULL,
  har_mapping_info=FALSE,
  sl4_extract_method="get_data_by_var",
  har_extract_method="get_data_by_var",
  decimals=4,
  rename_columns=TRUE,
  region_select=NULL,
  sector_select=NULL,
  subtotal_level=FALSE,
  plot_data=FALSE,
  output_formats="csv",
  sl4_output_name="sl4.data",
  har_output_name="har.plot.data",
  macro_output_name="GTAPMacro",
  add_scenario_ranking=FALSE,
  rank_column="ScenarioRank"
)