%% STDP_multiplicative_continuous_estimation.m
w_IJ_c_multiplicative_STDP_continuous(e_s_p,w_IJ_c_ind) = w_max + (w_0-w_max) .* exp(-m * Dw_p(e_s_p));
w_IJ_c_multiplicative_STDP_continuous(e_s_n,w_IJ_c_ind) = w_min + (w_0-w_min) .* exp(-m * Dw_n(e_s_n));
A_STa = (w_max*Dw_p(e_s_t) + w_min*Dw_n(e_s_t))./(Dw_p(e_s_t) + Dw_n(e_s_t));
w_IJ_c_multiplicative_STDP_continuous(e_s_t,w_IJ_c_ind) = A_STa + (w_0 - A_STa).*exp(-m*(Dw_p(e_s_t) + Dw_n(e_s_t)));