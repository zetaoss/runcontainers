FROM quay.io/jupyter/r-notebook:2026-12-07

USER root

RUN set -eux \
    && apt-get update && apt-get install -y --no-install-recommends \
    fonts-nanum \
    && rm -rf /var/lib/apt/lists/*

USER ${NB_UID}

# Keep the image's R: without the pin, packages whose newest builds need a newer R (r-catools, r-cluster, r-here
# with R 4.5.3 in 2026-12-07) make mamba re-solve the whole environment, which did not finish in hours.
RUN mamba install --yes \
    "r-base=$(R -s -e 'cat(format(getRversion()))')" \
    r-catools \
    r-cluster \
    r-clustergeneration \
    r-dplyr \
    r-epi \
    r-ggally \
    r-ggplot2 \
    r-glmnet \
    r-hash \
    r-here \
    r-lattice \
    r-leaps \
    r-lmtest \
    r-lubridate \
    r-mass \
    r-metrics \
    r-mlbench \
    r-nnet \
    r-party \
    r-partykit \
    r-plotly \
    r-psych \
    r-readxl \
    r-reshape \
    r-rocr \
    r-rpart \
    r-rvest \
    r-sampling \
    r-scatterplot3d \
    r-sqldf \
    r-tm \
    && mamba clean --all -f -y \
    && fix-permissions "${CONDA_DIR}" \
    && fix-permissions "/home/${NB_USER}"
