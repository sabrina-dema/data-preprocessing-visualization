# 00. Getting Started with R & RStudio

Introductory hands-on guide and practice script for setting up **R** and **RStudio**, running code from the script editor, managing packages, and troubleshooting common beginner syntax errors.

---

## Quick Setup
1. **Install R:** Download the latest release from [CRAN](https://cloud.r-project.org/).
2. **Install RStudio Desktop:** Download the free IDE from [Posit](https://posit.co/download/rstudio-desktop/).
3. **Install the Tidyverse:** Run `install.packages("tidyverse")` once in the RStudio **Console**.
4. **Create an RStudio Project:** Go to `File -> New Project` to keep your data, scripts, and outputs organized with relative paths.

---

## Essential RStudio Shortcuts

| Action | Windows / Linux | macOS |
| :--- | :---: | :---: |
| Run current line / selection | `Ctrl + Enter` | `Cmd + Enter` |
| Run entire script | `Ctrl + Shift + S` | `Cmd + Shift + S` |
| Insert assignment operator (`<-`) | `Alt + -` | `Option + -` |
| Restart R session | `Ctrl + Shift + F10` | `Cmd + Shift + F10` |
| View all keyboard shortcuts | `Alt + Shift + K` | `Option + Shift + K` |

---

## Practice Script
Open and work through [`r_rstudio_practice.R`](./r_rstudio_practice.R) line by line in RStudio. It covers:
* Using R as a calculator and creating objects with `<-`
* Naming conventions (`snake_case`) and case sensitivity
* Calling built-in functions (`seq()`, `c()`, `mean()`, `is.na()`) and using `?help`
* Loading packages (`library(tidyverse)`) and inspecting built-in datasets (`mpg`, `mtcars`)
* Four self-check debugging and plotting exercises (with solutions at the bottom of the script)
