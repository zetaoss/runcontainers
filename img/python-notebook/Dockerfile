FROM quay.io/jupyter/minimal-notebook:2026-12-07

ENV TF_CPP_MIN_LOG_LEVEL=2 \
    PATH="~/.local/bin:${PATH}"

RUN set -eux \
    && pip install --no-cache --no-cache-dir \
    BeautifulSoup4 \
    girth \
    matplotlib \
    natsort \
    numpy \
    opendatasets \
    pandas \
    requests \
    scikit-learn \
    seaborn \
    statsmodels \
    tensorflow-cpu
