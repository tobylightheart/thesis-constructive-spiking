%% run_STDP_estimation_sim_gaussian.m
clearvars;
close all;
clc;

% initialise simulation parameters and variables
init_sim_variables_gaussian;
init_STDP_estimation_antisymmetric;
init_network_gaussian;
for sd_ind = 1:sd_n
    for mu_ind = 1:mu_n
        w_IJ_additive_STDP = w_0 * ones(n_pre,n_post);
        w_IJ_multiplicative_STDP = w_0 * ones(n_pre,n_post);
        for m = 1:iter_end  % calculate weights up to iter_end = M (= 40)
            gen_spike_times_gaussian;       
            STDP_positive;
            STDP_additive_positive;
            STDP_multiplicative_positive;
            STDP_negative;
            STDP_additive_negative;
            STDP_multiplicative_negative;
        end
        w_IJ_record_ind = mu_ind + (sd_ind-1)*mu_n;
        record_weights_STDP_additive;
        record_weights_STDP_multiplicative;
        
        gen_spike_times_gaussian;
        STDP_positive;
        STDP_negative;
        STDC_eligibility;
        w_IJ_c_ind = mu_ind + (sd_ind-1)*mu_n;
        STDP_additive_estimation;
        STDP_multiplicative_estimation;
    end
end

figure_num = 0;
display_spike_gaussian;
display_results_histogram_images;
display_results_example_histogram;
display_results_mean_synapse_weights;