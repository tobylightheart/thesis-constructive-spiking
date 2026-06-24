%% init_network_poisson.m
n_pre = 1e5;                % number of presynaptic neurons
n_post = 1;                 % number of postsynaptic neurons

w_0 = (w_max-w_min)/2;      % initial weight of neurons
w_IJ_additive_STDP = w_0 * ones(n_pre,n_post);
w_IJ_multiplicative_STDP = w_0 * ones(n_pre,n_post);

w_IJ_record_dim = [n_pre, rate_n];
w_IJ_c_dim = [n_pre, rate_n];
init_weight_records_additive_STDP_estimation;
init_weight_records_multiplicative_STDP_estimation;