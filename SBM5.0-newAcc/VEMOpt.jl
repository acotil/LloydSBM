function ELBO(n_nodes::Int, prob_labels::Vector{Float64}, 
            prob_matrix::Matrix{Float64}, lab_matrix::Matrix{Float64}, 
            adj_matrix::Matrix{Int})::Float64
    
    elbo = sum(lab_matrix .* (log.(lab_matrix) - repeat(transpose(log.(prob_labels)), n_nodes, 1)))

    for i in 1:n_nodes, j in 1:n_nodes
        if adj_matrix[i,j] == 1
            elbo -= transpose(lab_matrix[i,:]) * log.(prob_matrix) * lab_matrix[j,:]
        elseif adj_matrix[i,j] == 0
            elbo -= transpose(lab_matrix[i,:]) * log.(1.0 .- prob_matrix) * lab_matrix[j,:]
        else
            println("wrong adj_matrix value in elbo")
        end
    end

    return(elbo)
end

function VEstep(n_nodes::Int, prob_labels::Vector{Float64}, prob_matrix::Matrix{Float64}, 
                lab_matrix::Matrix{Float64}, adj_matrix::Matrix{Int}, 
                max_iter_in::Int, cut_in::Float64, isfinite::Float64, 
                prob_min::Float64, tau_min::Float64, tau_max::Float64)::Matrix{Float64}

    # Initialisation
    current_lab_matrix = copy(lab_matrix)
    new_lab_matrix = Matrix{Float64}([;;])
    n_iter_in = 1
    current_mean_dTV = 1.0

    while true

        tau = repeat(transpose(log.(prob_labels)), n_nodes, 1)

        for i in 1:n_nodes, j in 1:n_nodes
            if adj_matrix[i,j] == 1
                tau[i,:] += log.(prob_matrix) * current_lab_matrix[j,:]
                tau[j,:] += transpose(transpose(current_lab_matrix[i,:]) * log.(prob_matrix)) 
            elseif adj_matrix[i,j] == 0
                tau[i,:] += log.(1.0 .- prob_matrix) * current_lab_matrix[j,:]
                tau[j,:] += transpose(transpose(current_lab_matrix[i,:]) * log.(1.0 .- prob_matrix)) 
            end            
        end

        # thresholding of tau
        tau = min.(tau, tau_max)

        # Compute new_lab_matrix from tau
        new_lab_matrix = exp.(tau)
        new_lab_matrix ./= sum(new_lab_matrix, dims = 2)

        # thresholding of new_lab_matrix
        new_lab_matrix = max.(new_lab_matrix, prob_min)

        # Compute distance between new_lab_matrix and current_lab_matrix
        new_mean_dTV = sum(abs.(new_lab_matrix - current_lab_matrix)) / (2 * n_nodes)

        if new_mean_dTV >= current_mean_dTV # Si ça marche pas penser à revérifier leur histoire de oldDecrease et Decrease
            new_lab_matrix = copy(current_lab_matrix)
            break

        elseif new_mean_dTV < cut_in || new_mean_dTV >= isfinite || n_iter_in >= max_iter_in
            break

        else
            current_lab_matrix = copy(new_lab_matrix)
            current_mean_dTV = new_mean_dTV
            n_iter_in += 1
        end
    end
    return(new_lab_matrix)
end

function VEMEstimate(n_labels::Int, ini_lab_matrix::Matrix{Float64}, adj_matrix::Matrix{Int}, 
                    max_iter_out::Int, max_time::Float64, cut_out::Float64, cut_in::Float64, max_iter_in::Int)

    # Global parameters
    prob_min = eps(Float64)
    prob_max = 1.0 - prob_min
    isfinite = prevfloat(typemax(Float64))
    tau_min = log(prob_min) 
    tau_max = log(isfinite) - log(n_labels)

    # Initialisation
    n_iter = 1
    status = "OTHER_STATUS"
    start = time()
    n_nodes = size(ini_lab_matrix, 1)

    # Loading initial state and thresholding
    current_lab_matrix = copy(ini_lab_matrix)
    current_lab_matrix = max.(current_lab_matrix, prob_min)

    # Compute initial prob_labels and prob_matrix and thresholding
    current_prob_labels = CalculateProbLabels(current_lab_matrix)
    current_prob_labels = max.(current_prob_labels, prob_min)

    current_prob_matrix = CalculateProbMatrix(current_lab_matrix, adj_matrix)
    current_prob_matrix = min.(current_prob_matrix, prob_max)
    current_prob_matrix = max.(current_prob_matrix, prob_min)  

    # Compute initial elbo
    current_elbo = ELBO(n_nodes, current_prob_labels, current_prob_matrix, current_lab_matrix, adj_matrix)
    
    # Heredity
    new_lab_matrix = Matrix{Float64}([;;])
    new_prob_labels = Vector{Float64}()
    new_prob_matrix = Matrix{Float64}([;;])

    while true

        # Compute new_lab_matrix with fixed point method from current_prob_labels and current_prob_matrix 
        new_lab_matrix  = VEstep(n_nodes, current_prob_labels, current_prob_matrix, 
                                current_lab_matrix, adj_matrix, 
                                max_iter_in, cut_in, isfinite, 
                                prob_min, tau_min, tau_max)

        # Compute new_prob_labels and new_prob_matrix from new_lab_matrix and thresholding
        new_prob_labels = CalculateProbLabels(new_lab_matrix)
        new_prob_labels = max.(new_prob_labels, prob_min)

        new_prob_matrix = CalculateProbMatrix(new_lab_matrix, adj_matrix)
        new_prob_matrix = min.(new_prob_matrix, prob_max)
        new_prob_matrix = max.(new_prob_matrix, prob_min)

        # Compute new_elbo and relbo
        new_elbo = ELBO(n_nodes, new_prob_labels, new_prob_matrix, new_lab_matrix, adj_matrix)
        relative_error_elbo = abs(new_elbo - current_elbo) / current_elbo

        if relative_error_elbo < cut_out || relative_error_elbo >= isfinite
            status = "CONVERGENCE" 
            break
        elseif n_iter >= max_iter_out
            status = "ITER_LIMIT"
            break
        elseif time() - start >= max_time
            status = "TIME_LIMIT"
            break
        else
            current_lab_matrix = copy(new_lab_matrix)
            current_prob_labels = copy(new_prob_labels)
            current_prob_matrix = copy(new_prob_matrix)
            current_elbo = new_elbo
            n_iter += 1
        end
    end

    new_lab_vector = lab_matrix_to_vector(new_lab_matrix)
    estim_LLH = CalculateLLH(new_lab_vector, new_prob_matrix, adj_matrix)
    computation_time = time() - start
    
    return(lab_matrix_to_vector(ini_lab_matrix), new_lab_vector, new_lab_matrix, new_prob_labels, new_prob_matrix, estim_LLH, computation_time, n_iter, status)     
    
end