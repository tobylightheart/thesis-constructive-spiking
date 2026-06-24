%% init_network_ideal.m
n_pre_dim = [25,27];    % dimensions of presynaptic neurons (from Dt_pre)
n_pre = n_pre_dim(1)*n_pre_dim(2);      % number of presynaptic neurons
n_post = 1;                             % number of postsynaptic neurons

w_0 = (w_max-w_min)/2;                  % initial weight of neurons
w_IJ_additive_STDP = w_0 * ones(n_pre,n_post);
w_IJ_multiplicative_STDP = w_0 * ones(n_pre,n_post);

w_IJ_record_dim = [n_pre, iter_end+1];
w_IJ_c_dim = [n_pre, iter_end+1];
init_weight_records_additive_STDP_estimation;
init_weight_records_multiplicative_STDP_estimation;
init_weight_records_multiplicative_STDP_continuous_estimation;
w_IJ_record_ind = 1;
w_IJ_additive_STDP_record(:,w_IJ_record_ind) = w_IJ_additive_STDP;
w_IJ_multiplicative_STDP_record(:,w_IJ_record_ind) = w_IJ_multiplicative_STDP;
w_IJ_c_ind = 1;
w_IJ_c_additive_STDP(:,w_IJ_c_ind) = w_0;
w_IJ_c_multiplicative_STDP(:,w_IJ_c_ind) = w_0;
w_IJ_c_multiplicative_STDP_continuous(:,w_IJ_c_ind) = w_0;