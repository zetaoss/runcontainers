ARG IMAGE
FROM ${IMAGE}
# bob: python runbox.py; plt.show() saves plot1.png, plot2.png, ..., which bob collects.
RUN printf '%s\n' 'import numpy, pandas, yaml, requests, bs4, natsort' 'import matplotlib.pyplot as plt' \
    'print(pandas.Series(numpy.arange(3)).sum())' 'plt.plot([1, 2, 3]); plt.show()' 'plt.figure(); plt.bar([1], [2]); plt.show()' > runbox.py \
    && test "$(python runbox.py)" = 3 && test -s plot1.png && test -s plot2.png \
    && python -c 'from PIL import Image; assert Image.open("plot1.png").size == (400, 400)'
