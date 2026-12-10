ARG IMAGE
FROM ${IMAGE}
# bob (as root): touch oblivoir.sty && pdflatex -halt-on-error runbox.tex && convert runbox.pdf -strip p%d.png
USER root
RUN printf '%s\n' '\documentclass{article}' '\usepackage{kotex}' '\begin{document}' '안녕 $x^2$' '\end{document}' > runbox.tex \
    && touch oblivoir.sty && pdflatex -halt-on-error runbox.tex > /dev/null && convert runbox.pdf -strip p%d.png && test -s p0.png
