%% init_sim_variables_gaussian.m
rng('default');
iter_end = 40;					% number of STDP update iterations
sd_Dt_pre = [1 2 5];            % standard deviation of Dt_pre
sd_n = size(sd_Dt_pre,2);
mu_Dt_pre = -40 : 1 : 40;       % mean spike-times of Dt_pre      
mu_n = size(mu_Dt_pre,2);