#dir.create(Sys.getenv("R_LIBS_USER"), showWarnings = FALSE, recursive = TRUE)

## Install multiple packages.
#install.packages(c("nlme", "lme4", "lmerTest", "phia", "snow", "data.table"), Sys.getenv("R_LIBS_USER"), repos = "https://repo.miserver.it.umich.edu/cran/" )

# Force your user library to be first
.libPaths(c("~/R/library", .libPaths()))
.libPaths()

install.packages(
  c("data.table"),
  lib = "~/R/library",
  repos = "https://cloud.r-project.org",
  type = "source"
)

install.packages(
  c("phia"),
  lib = "~/R/library",
  repos = "https://cloud.r-project.org",
  type = "source"
)

install.packages(
  c("snow"),
  lib = "~/R/library",
  repos = "https://cloud.r-project.org",
  type = "source"
)

install.packages(
  c("lmerTest"),
  lib = "~/R/library",
  repos = "https://cloud.r-project.org",
  type = "source"
)

library(data.table)
library(phia)
library(snow)
library(lmerTest)
