%% run_STDP_estimation_sim_poisson.m
clearvars;
close all;
clc;

% initialise simulation parameters and variables
init_sim_variables_poisson;
init_STDP_estimation_antisymmetric;
init_network_poisson;
for r = 1:rate_n
    w_IJ_additive_STDP = w_0 * ones(n_pre,n_post);
    w_IJ_multiplicative_STDP = w_0 * ones(n_pre,n_post);
    for m = 1:iter_end  % calculate weights up to iter_end = M (= 40)
        gen_spike_times_poisson;       
        STDP_positive;
        additive_STDP_positive;
        multiplicative_STDP_positive;
        STDP_negative;
        additive_STDP_negative;
        multiplicative_STDP_negative;
    end
    w_IJ_record_ind = r;
    record_weights_additive_STDP;
    record_weights_multiplicative_STDP;

    gen_spike_times_poisson;
    STDP_positive;
    STDP_negative;
    STDC_eligibility;
    w_IJ_c_ind = r;
    additive_STDP_estimation;
    multiplicative_STDP_estimation;
end

figure_num = 0;
display_spike_poisson;
display_results_histogram_poisson;