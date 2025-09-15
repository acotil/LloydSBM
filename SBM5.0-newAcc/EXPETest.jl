using LinearAlgebra, Plots, Random, Distributions, DelimitedFiles, Statistics, Clustering

include("Auxiliaries.jl")
include("SBM.jl")
include("LabeledGraph.jl")
include("SBMEstimator.jl")
include("Experiment.jl")

# --- Simulation parameters ----------------------------------------------------------------------------

n_simu = 1000
max_iter = 100
max_time = 10.0
form_prob_labels(x) = [(1-x)/3,1/3,(1+x)/3]
form_prob_matrix = "asymmetric"
level = 0.95
seed = nothing
simu_params = SimuParamSet(n_simu, form_prob_labels, form_prob_matrix, level, seed)

path_sims = nothing
path_estims = nothing
path_results = "/home/adriencotil/Documents/Code/SBM/Experiments/Test/EXPETest"

# ------------------------------------------------------------------------------------------------------

# --- EXPEA --------------------------------------------------------------------------------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(100)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.5, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
line_colors = [RGB{Float64}(0.7, 0.0, 0.6),vector_colors[7],vector_colors[9]]
line_markers = [vector_markers[1],vector_markers[8],vector_markers[7]]

benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expeA = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expeA" => expeA)

keys_expe = ["expeA"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims)