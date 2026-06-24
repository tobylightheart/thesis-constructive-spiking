%% STDP_additive_estimation.m
w_IJ_c_additive_STDP(e_s_p, w_IJ_c_ind) = min(w_max, w_0 + m*Dw_p(e_s_p));
w_IJ_c_additive_STDP(e_s_n, w_IJ_c_ind) = max(w_min, w_0 - m*Dw_n(e_s_n));
w_IJ_c_additive_STDP(e_s_t, w_IJ_c_ind) = min(w_max - Dw_n(e_s_t), max(w_min, w_0 + m*(Dw_p(e_s_t) - Dw_n(e_s_t))));