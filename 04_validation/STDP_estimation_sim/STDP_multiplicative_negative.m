%% STDP_multiplicative_negative.m
w_IJ_multiplicative_STDP = w_IJ_multiplicative_STDP + (w_min-w_IJ_multiplicative_STDP).*Dw_n;