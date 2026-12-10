FROM python:3.15-slim
COPY requirements.txt /tmp/
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends time \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir --root-user-action=ignore -r /tmp/requirements.txt \
    && rm /tmp/requirements.txt

# plt.show() saves each figure as plot1.png, plot2.png, ... in the working directory, which bob collects.
# runbox_backend.py is a backend module selected with MPLBACKEND, so nothing in matplotlib or a versioned path is patched.
COPY runbox_backend.py /opt/runbox/

ENV TF_CPP_MIN_LOG_LEVEL=2 \
    PYTHONPATH=/opt/runbox \
    MPLBACKEND=module://runbox_backend
USER user01
WORKDIR /home/user01/
