%% init_STDP_estimation_antisymmetric.m
w_max = 1;              % maximum synapse weight
w_min = 0;              % minimum synapse weight
% STDP curve parameters (antisymmetric)
A_p = 0.015;            % positive amplitude
A_n = 0.015;            % negative amplitude
STDP_tau = 20;          % time constant (tau_p = tau_n)
% Spike-Timing-Dependent Construction parameters
T_p = 2.5*STDP_tau;     % eligible spike-times for positive STDP estimation
T_n = 2.5*STDP_tau;     % eligible spike-times for negative STDP estimation