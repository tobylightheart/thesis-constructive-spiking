%% init_network_gaussian.m
n_pre = 1e4;                % number of presynaptic neurons
n_post = 1;                 % number of postsynaptic neurons

w_0 = (w_max-w_min)/2;      % initial weight of neurons
w_IJ_additive_STDP = w_0 * ones(n_pre,n_post);
w_IJ_multiplicative_STDP = w_0 * ones(n_pre,n_post);

w_IJ_record_dim = [n_pre, mu_n*sd_n];
w_IJ_c_dim = [n_pre, mu_n*sd_n];
init_weight_records_STDP_additive_estimation;
init_weight_records_STDP_multiplicative_estimation;