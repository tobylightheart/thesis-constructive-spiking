%% run_STDP_estimation_sim_ideal.m
clearvars;
close all;
clc;

% initialise simulation parameters and variables
iter_end = 50;              % number of STDP update iterations
init_STDP_estimation_antisymmetric;
init_network_ideal;
init_spike_times_ideal;
for m = 1:iter_end          % calculate weights up to iter_end = 50 (= M)
    STDP_positive;
    additive_STDP_positive;
    multiplicative_STDP_positive;
    STDP_negative;
    additive_STDP_negative;
    multiplicative_STDP_negative;
    w_IJ_record_ind = w_IJ_record_ind + 1;
    record_weights_additive_STDP;
    record_weights_multiplicative_STDP;
    
    STDC_eligibility;
    w_IJ_c_ind = w_IJ_c_ind + 1;
    additive_STDP_estimation;
    multiplicative_STDP_estimation;
    multiplicative_STDP_continuous_estimation;
end

figure_num = 0;
display_spike_pairs;
display_results_spike_pairs;
display_spike_triplets;
display_results_spike_triplets;    