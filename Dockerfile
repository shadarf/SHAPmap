# Dockerfile for SHAPmap Workflow

FROM bioconductor/bioconductor_docker:RELEASE_3_18

LABEL maintainer="Shad Arif Mohammed"
LABEL description="SHAPmap workflow — SHAP spatial heatmaps from MSI data"

# -- System libraries required by R packages
RUN apt-get update && apt-get install -y --no-install-recommends \
        libcurl4-openssl-dev \
        libssl-dev \
        libxml2-dev \
        libgit2-dev \
        pandoc \
    && rm -rf /var/lib/apt/lists/*

# -- CRAN packages
RUN Rscript -e "\
  install.packages(c( \
    'remotes', \
    'xgboost', \
    'data.table', \
    'viridisLite', \
    'pROC', \
    'treeshap', \
    'Matrix', \
    'knitri', \
    'rmarkdown' \
  ), repos = 'https://cloud.r-project.org', Ncpus = parallel::detectCores()) \
"

# -- GitHub packages
RUN Rscript -e "remotes::install_github('CeMOS-Mannheim/moleculaR', upgrade = 'never')"

# -- Create directories
WORKDIR /workflow

# -- Copy workflow script
COPY 03_SHAPmap_workflow_docker.Rmd ./03_SHAPmap_workflow.Rmd

# -- Copy sample data (both files required for sample data mode)
# Copy these files BEFORE building if you want built-in sample data
COPY raw/data/input/trainSet_spmat.rds /data/sample/input/
COPY raw/data/input/t3_lbls.csv /data/sample/input/

# -- Volume mount points
VOLUME ["/data/input", "/data/output"]

# -- Entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]