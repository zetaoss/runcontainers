import itertools

import matplotlib
from matplotlib.backend_bases import FigureManagerBase, _Backend
from matplotlib.backends.backend_agg import FigureCanvasAgg

matplotlib.rcParams["figure.figsize"] = (4, 4)
_numbers = itertools.count(1)


class FigureManagerRunbox(FigureManagerBase):
    def show(self):
        self.canvas.figure.savefig(f"plot{next(_numbers)}.png")


class FigureCanvasRunbox(FigureCanvasAgg):
    manager_class = FigureManagerRunbox


@_Backend.export
class _BackendRunbox(_Backend):
    FigureCanvas = FigureCanvasRunbox
    FigureManager = FigureManagerRunbox
