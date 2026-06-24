%% STDP_multiplicative_estimation.m
w_IJ_c_multiplicative_STDP(e_s_p, w_IJ_c_ind) = w_max + (w_0 - w_max).*(1 - Dw_p(e_s_p)).^m;  
w_IJ_c_multiplicative_STDP(e_s_n, w_IJ_c_ind) = w_min + (w_0 - w_min).*(1 - Dw_n(e_s_n)).^m;
A_ST = (w_max*Dw_p(e_s_t).*(1-Dw_n(e_s_t)) + w_min*Dw_n(e_s_t)) ./ (1 - (1-Dw_p(e_s_t)).*(1-Dw_n(e_s_t)));
w_IJ_c_multiplicative_STDP(e_s_t, w_IJ_c_ind) = A_ST + (w_0 - A_ST).*((1-Dw_p(e_s_t)).^m).*((1-Dw_n(e_s_t)).^m);