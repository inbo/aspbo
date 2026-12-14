## Brief description

This workflow automates downloading, enriching, and preparing the GRIIS checklist data for checklist-based indicators.
The following steps are all automatically performed:

- the environment is prepared on `ubuntu-latest` with R, pandoc, required Linux system libraries, cached/installed R packages (`./src/get_GRIIS/install_packages_get_griis.R` and `./src/install_alienSpecies.R`), and AWS credentials
- `./src/get_GRIIS/download_griis_checklist.R` runs `./src/get_GRIIS/01_get_data_input_checklist_indicators.Rmd` to fetch and process the GRIIS checklist from GBIF, moves `data_input_checklist_indicators.tsv` to `./data/output/UAT_processing/`, and runs `./src/get_GRIIS/GRIIS_processing.Rmd` to add multilingual vernacular names, recalculate last observation years from occurrence data, check taxon ranks, and export the updated `data_input_checklist_indicators.tsv`
- changes are committed and pushed to `automatic-griis-checklist` and opened as a pull request targeting `uat` using `./.github/PR_download_griis_checklist.md`

All the steps above are triggered by `./.github/workflows/get_griis_checklist.yaml`<sup>1</sup>.

<sup>1</sup>Runs on `workflow_dispatch` and on a schedule at 00:00 on day 1 of every month from January through December (`0 0 1 1-12 *`).