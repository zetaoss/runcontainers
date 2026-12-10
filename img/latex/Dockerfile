#### images
# texlive/texlive:latest-minimal # 886MB
# texlive/texlive:latest-small   # 1.08GB

# latest-small is the only small tag of the current TeX Live; TLyyyy-historic tags are full schemes.
FROM texlive/texlive:latest-small

#### mirror
# mirror.ctan.org redirects to a mirror near the build (kakao from Korea, a US mirror on GitHub Actions). A fixed
# mirror breaks the build when it goes down (mirror.navercorp.com stopped answering in 2026-12). A redirected
# mirror can fail too (ctan.math.utah.edu in the v0.4.0 release), so tlmgr retries; each try may get another.

# $ docker run -it --rm texlive/texlive:latest-small pdflatex --version | head -1
# pdfTeX 3.141592653-2.6-1.40.28 (TeX Live 2025)
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info beamer'   | grep installed:
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info geometry' | grep installed:
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info memoir'   | grep installed:
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info pgf'      | grep installed:
# installed:   Yes
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info kotex-oblivoir' | grep installed:
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info kotex-plain'    | grep installed:
# $ docker run -it --rm texlive/texlive:latest-small sh -c 'tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet; tlmgr info nanumtype1'     | grep installed:
# installed:   No

RUN set -eux \
    && pdflatex --version \
    && tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet \
    && for i in 1 2 3; do \
        tlmgr update --self && tlmgr install kotex-oblivoir kotex-plain nanumtype1 && break; \
        [ "$i" = 3 ] && exit 1; sleep 10; \
      done

USER root
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    ghostscript \
    imagemagick \
    && rm -rf /var/lib/apt/lists/* \
    && mv /etc/ImageMagick-7/policy.xml /etc/ImageMagick-7/policy.xmlout

USER user01
WORKDIR /home/user01/
