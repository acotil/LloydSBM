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
path_results = "/home/adriencotil/Documents/Code/SBM/Experiments/Asymmetric/Test/EXPEID"

# ------------------------------------------------------------------------------------------------------

# --- EXPEIDA : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON ACCURACY ------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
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
expeIDA = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# --- EXPEIDB : COMPARAISON DES METHODES SPECTRAL + LOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["Spectral","Sp+LloydL1", "Sp+LloydHuber0.05", "Sp+LloydL2"]
estimators["Spectral"] = SBMEstimator("Spectral", reg_coeff = reg_coeff)
estimators["Sp+LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Sp+LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Sp+LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)

benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expeIDB = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# --- EXPEIDC : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(20)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1","LloydMLE","GD","VEM"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydMLE"] = SBMEstimator("LloydMLE", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["GD"] = SBMEstimator("GD", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["VEM"] = SBMEstimator("VEM", cut_out = 1e-10, cut_in = 1e-4, max_iter = max_iter, max_iter_in = 10, max_time = max_time, with_ini = true)

benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expeIDC = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ----------------------------------------------------------------------------------------------------------------

# --- EXPEIDD : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(20)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25

output = "GraphPB"

# estimators parameters

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["Spectral","Spectral+LloydL1","Spectral+LloydMLE","Spectral+GD", "Spectral+VEM"]
estimators["Spectral"] = SBMEstimator("Spectral", reg_coeff = reg_coeff)
estimators["Spectral+LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+LloydMLE"] = SBMEstimator("LloydMLE", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+GD"] = SBMEstimator("GD", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+VEM"] = SBMEstimator("VEM", cut_out = 1e-10, cut_in = 1e-4, max_iter = max_iter, max_iter_in = 10, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)

benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expeIDD = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output)

# ------------------------------------------------------------------------------------------------------

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expeIDA" => expeIDA, "expeIDB" => expeIDB, "expeIDC" => expeIDC, "expeIDD" => expeIDD)

keys_expe = ["expeIDA", "expeIDB", "expeIDC", "expeIDD"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims)