using BenchmarkTools
using PyQDecoders: pm, sps

const SUITE = BenchmarkGroup()

H = sps.csc_matrix(
    [1 1 0 0 0;
     0 1 1 0 0;
     0 0 1 1 0;
     0 0 0 1 1])
matching = pm.Matching(H, weights=[4, 3, 2, 3, 4])
syndrome = [0, 1, 0, 1]

SUITE["pymatching"] = BenchmarkGroup(["pymatching"])
SUITE["pymatching"]["decode"] = @benchmarkable $matching.decode($syndrome) evals=1
