include("Parameters.jl")

Benchmarks = ["iter", "time", "accuracy", "DeltaForward", "DeltaBackward", "Gamma", "LLH", "n_lab"]

struct ExpeParamSet
    parameters::Dict{String,Parameter}
    keys_parameters::Vector{String}
    estimators::Dict{String,SBMEstimator} 
    keys_estimators::Vector{String}
    benchmarks::Vector{String}
    output::Union{Nothing,String}
    line_colors::Union{Nothing,Vector{RGB{Float64}}}
    line_markers::Union{Nothing,Vector{Symbol}}
    #=
    Ajouter les vérifications suivantes :
        1) vérifier n_labels positif
        2) vérifier n_nodes positif 
        3) vérifier que le type d'entré de form_pro_matrix est Float64 et que sont type de sortie est vecteur de proba de taille n_labels
        4) vérifier que la taille de form_prob_matrix est de taille n_labels x n_labels, que ses entrés sont dans {0,1} et que sa diagonal contient que des 1
        5) vérifier que p_intra et dans [0,1]
        6) idem pour p_inter
        7) idem pour noise_ini
        8) vérifier n_simu positif
        9) vérifier que les benchmarks appartiennent tous à Benchmarks
        10) si seed est donné, vérifier que c'est conforme (rechercher ce qui est attendu)
    =#
    function ExpeParamSet(parameters::Dict{String,Parameter},
                        keys_parameters::Vector{String},
                        estimators::Dict{String,SBMEstimator}, 
                        keys_estimators::Vector{String},
                        benchmarks::Vector{String},
                        output::Union{Nothing,String} = nothing,
                        line_colors::Union{Nothing,Vector{RGB{Float64}}} = nothing,
                        line_markers::Union{Nothing,Vector{Symbol}} = nothing)

        # Check if keys_estimators and line_colors have the same size
        if line_colors !== nothing
            if length(line_colors) != length(keys_estimators)
                throw(ArgumentError(string("line_colors and keys_estimators must have the same size.")))
            end
        end
        
        # Check if keys_estimators and line_markers have the same size
        if line_markers !== nothing
            if length(line_markers) != length(keys_estimators)
                throw(ArgumentError(string("line_markers and keys_estimators must have the same size.")))
            end
        end

        return(new(parameters,keys_parameters,estimators,keys_estimators,benchmarks,output,line_colors,line_markers))
    end
end