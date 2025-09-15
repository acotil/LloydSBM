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
path_results = "/home/adriencotil/Documents/Code/SBM/Experiments/Test/EXPE0"

# ------------------------------------------------------------------------------------------------------

# --- EXPE0A : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON ACCURACY ------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(100)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

benchmarks = ["accuracy"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0A = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0B : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON DELTAFORWARD --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(100)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

benchmarks = ["DeltaForward"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0B = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0C : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON DELTABACKWARD -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(100)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

benchmarks = ["DeltaBackward"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0C = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0D : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma ---------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(100)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0D = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe0A" => expe0A, "expe0B" => expe0B, "expe0C" => expe0C, "expe0D" => expe0D)

keys_expe = ["expe0A", "expe0B", "expe0C", "expe0D"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims)