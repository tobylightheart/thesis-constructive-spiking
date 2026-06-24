%% generate_histogram_matrices_gaussian.m
bin_edges = 0 : 0.02 : 1;
n_bins = length(bin_edges)-1;
w_IJ_hist_mat = zeros(mu_n, n_bins, sd_n, 4);

for sd_ind = 1:sd_n
  for mu_ind = 1:mu_n
    w_IJ_ind = mu_ind + (sd_ind-1)*mu_n;
    w_IJ_hist_mat(mu_ind,:,sd_ind, 1) = histcounts(w_IJ_additive_STDP_record(:,w_IJ_ind),bin_edges)/n_pre;
    w_IJ_hist_mat(mu_ind,:,sd_ind, 2) = histcounts(w_IJ_c_additive_STDP(:,w_IJ_ind),bin_edges)/n_pre;
    w_IJ_hist_mat(mu_ind,:,sd_ind, 3) = histcounts(w_IJ_multiplicative_STDP_record(:,w_IJ_ind),bin_edges)/n_pre;
    w_IJ_hist_mat(mu_ind,:,sd_ind, 4) = histcounts(w_IJ_c_multiplicative_STDP(:,w_IJ_ind),bin_edges)/n_pre;
  end
end