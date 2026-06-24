%% init_sim_variables_poisson.m
rng('default');
iter_end = 40;							% number of STDP update iterations
rate_poisson = [0.005, 0.01, 0.02, 0.1];    % Poisson rates
rate_n = length(rate_poisson);