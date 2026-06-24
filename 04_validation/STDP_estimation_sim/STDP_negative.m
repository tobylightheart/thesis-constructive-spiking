%% STDP_negative.m
Dw_n = A_n*exp(-Dt_pre(:,2)/STDP_tau);    % STDP curve value