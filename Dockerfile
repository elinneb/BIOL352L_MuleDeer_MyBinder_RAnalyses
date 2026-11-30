FROM rocker/binder:4.4.2

USER root

# Install CRAN packages used in the R Markdown lessons
RUN install2.r --error --skipinstalled \
    tidyverse \
    vegan \
    rmarkdown \
    knitr \
    BiocManager \
    ape \
    pegas \
    adegenet \
    hierfstat \
    ggplot2

# phyloseq is installed through Bioconductor
RUN R -q -e "BiocManager::install('phyloseq', ask = FALSE, update = FALSE)"

# Confirm that the essential packages installed successfully
RUN R -q -e "library(tidyverse); library(phyloseq); library(vegan); library(ape); library(pegas); library(adegenet); library(hierfstat); library(ggplot2)"

# Copy the lessons and datasets into the Binder workspace
COPY --chown=rstudio:rstudio . /home/rstudio

# Start RStudio using the Cobalt editor theme
RUN mkdir -p /home/rstudio/.config/rstudio && \
    printf '{\n  "editor_theme": "Cobalt"\n}\n' \
    > /home/rstudio/.config/rstudio/rstudio-prefs.json && \
    chown -R rstudio:rstudio /home/rstudio/.config

USER rstudio
WORKDIR /home/rstudio
