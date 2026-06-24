%% display_synapse_weight_histogram_image.m
imagesc([mu_Dt_pre(1),mu_Dt_pre(end)], [1/100,1-1/100], w_IJ_hist_mat(:,:,sd_ind,w_IJ_hist_ind)', [0,1]);
axis xy;
ax.FontSize = 10;
ax.XTick = mu_Dt_pre(1:(mu_n-1)/4:end);
ax.YTick = (0:4)/4;
ylim([w_min-0.05, w_max+0.05]);
colormap(cmap_inv_grey);