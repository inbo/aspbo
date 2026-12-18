# load required packages (install them if needed) ####
installed <- rownames(installed.packages())
required <- c("remotes", "aws.s3", "aws.ec2metadata")
if (!all(required %in% installed)) {
  install.packages(required[!required %in% installed], dependencies = TRUE)
}

# Test if minimum version of aws.s3 is installed ####
if (packageVersion("aws.s3") < "0.3.22") {
  install.packages("devtools")
  cat("aws.s3 version:", paste(unlist(packageVersion("aws.s3")), collapse = "."), "\n
      ==> installing v0.3.22 from https://rforge.net")
  remotes::install_version("aws.s3", version = "0.3.22", repos = "https://rforge.net")
}else{
  cat("aws.s3 version:", paste(unlist(packageVersion("aws.s3")), collapse = "."), "\n")
}

# ensure dependencies are installed ####
if(!requireNamespace("aws.ec2metadata", quietly = TRUE)){
  warning("1st 'aws.ec2metadata' installation failed, retrying")
  remotes::install_version("aws.ec2metadata", version = "0.2.0",
                           dependencies = TRUE)
}

Sys.setenv(ARROW_R_DEV = "true")
install.packages("arrow", repos = "https://cloud.r-project.org")

remotes::install_version("slickR",
                         version = "0.6.0",
                         repos = "https://cran.r-project.org")
remotes::install_github("trafficonese/leaflet.extras", force = TRUE)
remotes::install_github("inbo/INBOtheme@v0.5.9", force = TRUE)

# install alienSpecies ####
# Switch branch to any development branch 
# If it no longer exists (merged or deleted) it falls back to UAT
repo <- "inbo/alien-species-portal"
branch <- "224-pimp-checklist-indicators-page"

print(paste0("Installing alienSpecies@", branch))

tryCatch(
  remotes::install_github(
    paste0(repo, "@", branch),
    subdir = "alienSpecies",
    force = TRUE
  ),
  error = function(e) {
    message("Could not install from '", branch, "'. Falling back to 'uat'...")
    remotes::install_github(
      paste0(repo, "@uat"),
      subdir = "alienSpecies",
      force = TRUE
    )
  }
)
