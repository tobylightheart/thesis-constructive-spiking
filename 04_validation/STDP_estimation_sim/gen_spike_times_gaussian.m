%% gen_spike_times_gaussian.m
Dt_gaussian = mu_Dt_pre(mu_ind) + sd_Dt_pre(sd_ind)*randn(n_pre,1);
Dt_pre = [-inf(n_pre,1), inf(n_pre,1)];
Dt_pre(Dt_gaussian<0,1) = Dt_gaussian(Dt_gaussian<0);
Dt_pre(Dt_gaussian>=0,2) = Dt_gaussian(Dt_gaussian>=0);