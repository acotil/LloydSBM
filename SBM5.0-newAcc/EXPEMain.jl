using LinearAlgebra, Plots, Random, Distributions, DelimitedFiles, Statistics, Clustering

include("Auxiliaries.jl")
include("SBM.jl")
include("LabeledGraph.jl")
include("SBMEstimator.jl")
include("Experiment.jl")

# --- Global simulation parameters ----------------------------------------------------------------------------

n_simu = 1000
max_iter = 100
max_time = 10.0
form_prob_labels(x) = [(1-x)/3,1/3,(1+x)/3]
form_prob_matrix = "asymmetric"
level = 0.95
seed = nothing
simu_params = SimuParamSet(n_simu, form_prob_labels, form_prob_matrix, level, seed)

path = "/home/adriencotil/Documents/Code/SBM/Experiments/Asymmetric"


###############################
#EXPE0
###############################

# --- Simulation parameters ----------------------------------------------------------------------------

name_expeserie = "EXPE0"
path_sims = nothing
path_estims = nothing
path_results = string(path, "/EXPE0")

# --- Estimators parameters ----------------------------------------------------------------------------

estimators=Dict{String,SBMEstimator}()
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)

keys_estimators = ["LloydL1"]
line_colors = [vector_colors[1]]
line_markers = [vector_markers[1]]

# ------------------------------------------------------------------------------------------------------

# --- EXPE0A : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON ACCURACY ------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["accuracy"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0A = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0B : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON DeltaFORWARD --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["DeltaForward"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0B = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0C : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON DELTABACKWARD -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["DeltaBackward"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0C = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE0D : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma ---------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe0D = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe0A" => expe0A, "expe0B" => expe0B, "expe0C" => expe0C, "expe0D" => expe0D)

keys_expe = ["expe0A", "expe0B", "expe0C", "expe0D"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims, name_expeserie)


###############################
#EXPE1
###############################

# --- Simulation parameters ----------------------------------------------------------------------------

name_expeserie = "EXPE1"
path_sims = nothing
path_estims = nothing
path_results = string(path, "/EXPE1")

# --- Estimators parameters ----------------------------------------------------------------------------

estimators=Dict{String,SBMEstimator}()
keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, with_ini = true)

keys_estimators = ["LloydL1", "LloydHuber0.05", "LloydL2"]
line_colors = [vector_colors[1], vector_colors[2], vector_colors[3]]
line_markers = [vector_markers[1], vector_markers[2], vector_markers[3]]

# ------------------------------------------------------------------------------------------------------

# --- EXPE1A1 : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma --------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe1A1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE1A2 : COMPARAISON DES METHODES LLOYDHUBER PAR RAPPORT A N_LAB --------------------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["n_lab"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe1A2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# --------------------------------------------------------------------------------------------------------------

# --- EXPE1B1 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A L'HETEROGENEITE, CAS IDENTIFIABLE SELON Gamma -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1B1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------------------

# --- EXPE1B2 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A L'HETEROGENEITE, CAS NON IDENTIFIABLE SELON Gamma -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1B2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)


# --- EXPE1C1 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A LA PRECISION INITIALE, CAS IDENTIFIABLE SELON Gamma -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1C1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -------------------------------------------------------------------------------------------------------------------------

# --- EXPE1C2 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A LA PRECISION INITIALE, CAS NON IDENTIFIABLE SELON Gamma  -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1C2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -------------------------------------------------------------------------------------------------------------------------------------

#--- EXPE1D1 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A LA TAILLE DU GRAPH SELON Gamma ----------------------------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10, 20, 30, 40, 50, 60, 70, 80, 90, 100])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1D1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE1D2 : COMPARAISON DES METHODE LLOYDHUBER PAR RAPPORT A LA TAILLE DU GRAPH (metric = time) -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10, 20, 30, 40, 50, 60, 70, 80, 90, 100])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1D2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# --- EXPE1E : COMPARAISON DES METHODE LLOYDHUBER TABLEAU RECAPITULATIF --------------------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter([0.4, 0.8])
noise_ini = Parameter([0.2,1.0])
output = "Table"
benchmarks = ["Gamma","time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe1E = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe1A1" => expe1A1, "expe1A2" => expe1A2,
                                         "expe1B1" => expe1B1, "expe1B2" => expe1B2, 
                                         "expe1C1" => expe1C1, "expe1C2" => expe1C2, 
                                         "expe1D1" => expe1D1, "expe1D2" => expe1D2, 
                                         "expe1E" => expe1E)
 
keys_expe = ["expe1A1", "expe1A2", "expe1B1", "expe1B2", "expe1C1", "expe1C2", "expe1D1", "expe1D2", "expe1E"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims, name_expeserie)


###############################
#EXPE2
###############################

# --- Simulation parameters ----------------------------------------------------------------------------

name_expeserie = "EXPE2"
path_sims = nothing
path_estims = nothing
path_results = string(path, "/EXPE2")

# --- Estimators parameters ----------------------------------------------------------------------------

estimators=Dict{String,SBMEstimator}()
estimators["Spectral"] = SBMEstimator("Spectral", reg_coeff = reg_coeff)
estimators["Sp+LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Sp+LloydHuber0.05"] = SBMEstimator("LloydMix", metric = "Huber", Huber_const = 0.05, max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Sp+LloydL2"] = SBMEstimator("LloydMix", metric = "l2", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)

keys_estimators = ["Spectral","Sp+LloydL1", "Sp+LloydHuber0.05", "Sp+LloydL2"]
line_colors = [RGB{Float64}(0.7, 0.0, 0.6), vector_colors[1], vector_colors[2], vector_colors[3]]
line_markers = [vector_markers[15], vector_markers[1], vector_markers[2], vector_markers[3]]

# ---------------------------------------------------------------------------------------------------------

# --- EXPE2A1 : COMPARAISON DES METHODES SPECTRAL + LOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe2A1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE2A2 : COMPARAISON DES METHODES SPECTRAL + LOYDHUBER PAR RAPPORT A L'IDENTIFIABILITE SELON N_LAB -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["n_lab"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe2A2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -----------------------------------------------------------------------------------------------------------------------

# --- EXPE2B1 : COMPARAISON DES METHODES SPECTRAL + LLOYDHUBER PAR RAPPORT A L'HETEROGENEITE CAS IDENTIFIABLE -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe2B1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -----------------------------------------------------------------------------------------------------------------

# --- EXPE2B2 : COMPARAISON DES METHODES SPECTRAL + LLOYDHUBER PAR RAPPORT A L'HETEROGENEITE CAS NON IDENTIFIABLE -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe2B2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE2C : COMPARAISON DES METHODE SPECTRAL + LLOYDHUBER TABLEAU RECAPITULATIF ---------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(50)
param_prob_labels = Parameter([0.0, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter([0.4, 0.8])
noise_ini = Parameter(1.0)

output = "Table"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe2C = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe2A1" => expe2A1, "expe2A2" => expe2A2, 
                                        "expe2B1" => expe2B1, "expe2B2" => expe2B2, 
                                        "expe2C" => expe2C)
                                        
keys_expe = ["expe2A1", "expe2A2", "expe2B1", "expe2B2", "expe2C"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims, name_expeserie)


###############################
#EXPE3
###############################

# --- Simulation parameters ----------------------------------------------------------------------------

name_expeserie = "EXPE3"
path_sims = nothing
path_estims = nothing
path_results = string(path, "/EXPE3")

# --- Estimators parameters ----------------------------------------------------------------------------

estimators=Dict{String,SBMEstimator}()
estimators["LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["LloydMLE"] = SBMEstimator("LloydMLE", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["GD"] = SBMEstimator("GD", max_iter = max_iter, max_time = max_time, with_ini = true)
estimators["VEM"] = SBMEstimator("VEM", cut_out = 1e-10, cut_in = 1e-4, max_iter = max_iter, max_iter_in = 10, max_time = max_time, with_ini = true)

keys_estimators = ["LloydL1","LloydMLE","GD","VEM"]
line_colors = [vector_colors[1], vector_colors[5], vector_colors[7], vector_colors[9]]
line_markers = [vector_markers[1], vector_markers[11], vector_markers[7], vector_markers[8]]

# ------------------------------------------------------------------------------------------------------

# --- EXPE3A1 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe3A1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE3A2 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON N_LAB --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["n_lab"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe3A2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE3B1 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A L'HETEROGENEITE, CAS IDENTIFIABLE -----

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3B1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE3B2 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A L'HETEROGENEITE SELON Gamma, CAS NON IDENTIFIABLE -

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3B2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)


# --- EXPE3C1 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A LA PRECISION INITIALE SELON Gamma, CAS IDENTIFIABLE-----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3C1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE3C2 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A LA PRECISION INITIALESELON Gamma, CAS NON IDENTIFIABLE-----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3C2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -------------------------------------------------------------------------------------------------------------------------------------

# --- EXPE3D1 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A LA TAILLE DU GRAPH INITIALE SELON Gamma -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3D1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------------------------

# --- EXPE3D2 : COMPARAISON DES METHODES STATE-OF-THE-ART PAR RAPPORT A LA TAILLE DU GRAPH INITIALE SELON TIME -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
output = "GraphPB"
benchmarks = ["time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3D2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE3E : COMPARAISON DES METHODE STATE-OF-THE-ART TABLEAU RECAPITULATIF --------------------------------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter([0.0, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter([0.4, 0.8])
noise_ini = Parameter([0.2, 1.0])
output = "Table"
benchmarks = ["Gamma","time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe3E = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe3A1" => expe3A1, "expe3A2" => expe3A2, 
                                        "expe3B1" => expe3B1, "expe3B2" => expe3B2, 
                                        "expe3C1" => expe3C1, "expe3C2" => expe3C2,
                                        "expe3D1" => expe3D1, "expe3D2" => expe3D2,
                                        "expe3E" => expe3E)
                                        
keys_expe = ["expe3A1", "expe3A2", "expe3B1", "expe3B2", "expe3C1", "expe3C2", "expe3D2", "expe3D1", "expe3E"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims, name_expeserie)


###############################
#EXPE4
###############################

# --- Simulation parameters ----------------------------------------------------------------------------

name_expeserie = "EXPE4"
path_sims = nothing
path_estims = nothing
path_results = string(path, "/EXPE4")

# --- Estimators parameters ----------------------------------------------------------------------------

estimators=Dict{String,SBMEstimator}()
estimators["Spectral"] = SBMEstimator("Spectral", reg_coeff = reg_coeff)
estimators["Spectral+LloydL1"] = SBMEstimator("LloydMix", metric = "l1", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+LloydMLE"] = SBMEstimator("LloydMLE", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+GD"] = SBMEstimator("GD", max_iter = max_iter, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)
estimators["Spectral+VEM"] = SBMEstimator("VEM", cut_out = 1e-10, cut_in = 1e-4, max_iter = max_iter, max_iter_in = 10, max_time = max_time, reg_coeff = reg_coeff, with_ini = false)

keys_estimators = ["Spectral","Spectral+LloydL1","Spectral+LloydMLE","Spectral+GD", "Spectral+VEM"]
line_colors = [RGB{Float64}(0.7, 0.0, 0.6), vector_colors[1], vector_colors[5], vector_colors[7], vector_colors[9]]
line_markers = [vector_markers[15], vector_markers[1], vector_markers[11], vector_markers[7], vector_markers[8]]

# -----------------------------------------------------------------------------------------------------------------

# --- EXPE4A1 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON Gamma --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe4A1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -----------------------------------------------------------------------------------------------------------------

# --- EXPE4A2 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A L'IDENTIFIABILITE SELON N_LAB --

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0])
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["n_lab"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe4A2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# -----------------------------------------------------------------------------------------------------------------------

# --- EXPE4B1 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A L'HETEROGENEITE SELON Gamma CAS IDENTIFIABLE -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.4)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe4B1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

# --- EXPE4B2 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A L'HETEROGENEITE SELON Gamma CAS NON IDENTIFIABLE -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter(25)
param_prob_labels = Parameter([0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter(0.8)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]
expe4B2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ----------------------------------------------------------------------------------------------------------------------------

# --- EXPC4C1 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A LA TAILLE DU GRAPHE SELON Gamma -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["Gamma"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe4C1 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ----------------------------------------------------------------------------------------------------------------------------

# --- EXPC4C2 : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART PAR RAPPORT A LA TAILLE DU GRAPHE SELON TIME -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter(0.0)
p_intra = Parameter(0.9)
p_inter = Parameter(0.1)
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "GraphPB"
benchmarks = ["time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe4C2 = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ---------------------------------------------------------------------------------------------------

# --- EXPE4D : COMPARAISON DES METHODES SPECTRAL + STATE-OF-THE-ART TABLEAU RECAPITULATIF -----------

# simulation parameters
n_labels = Parameter(3)
n_nodes = Parameter([10,25,50])
param_prob_labels = Parameter([0.0, 0.7])
p_intra = Parameter(0.9)
p_inter = Parameter([0.4, 0.8])
noise_ini = Parameter(1.0)
reg_coeff = 0.25
output = "Table"
benchmarks = ["Gamma", "time"]

# building experiment
parameters = Dict{String,Parameter}(["K" => n_labels, 
                                    "N" => n_nodes, 
                                    "h" => param_prob_labels, 
                                    "a" => p_intra, 
                                    "b" => p_inter, 
                                    "ω" => noise_ini])
keys_parameters = ["K","N", "h", "a", "b", "ω"]

expe4D = ExpeParamSet(parameters, keys_parameters, estimators, keys_estimators, benchmarks, output, line_colors, line_markers)

# ------------------------------------------------------------------------------------------------------

expe_params = Dict{String,ExpeParamSet}("expe4A1" => expe4A1, "expe4A2" => expe4A2, 
                                        "expe4B1" => expe4B1, "expe4B2" => expe4B2,
                                        "expe4C1" => expe4C1, "expe4C2" => expe4C2, 
                                        "expe4D" => expe4D)
                                        
keys_expe = ["expe4A1", "expe4A2", "expe4B1", "expe4B2", "expe4C1", "expe4C2", "expe4D"]

Experiment(simu_params, expe_params, keys_expe, path_results, path_sims, path_estims, name_expeserie)
