%% display_results_example_histogram.m
mu_example = -7;
mu_ind = find(mu_Dt_pre==mu_example);
sd_example = 5;
sd_ind = find(sd_Dt_pre==sd_example);
w_IJ_hist_ind = 1;

fig_w = 12;
fig_h = 5;
new_figure_window_resize;

% left axes: histogram image
ax = subplot(1,2,1);
ax_pos_col = [0.12,0.25,0.39,0.65; 0.56,0.25,0.39,0.65];
display_synapse_weight_histogram_image;
title('addSTDP', 'FontWeight', 'normal', 'FontSize', 11);
h_xl = xlabel('\mu, mean \Delta{}t_{i,j} [ms]', 'FontSize', 11);
h_yl = ylabel('w_{i,j}[M]', 'FontSize', 11);

ax.Units = 'Normalized';
ax.Position = ax_pos_col(1,:);
h_yl.Units = 'Normalized';
h_yl.Position = h_yl.Position + [0.03,0,0];
h_xl.Units = 'Normalized';
h_xl.Position = h_xl.Position + [0,0.03,0];

line((mu_example)*[1 1], [w_min-0.1, w_max+0.1], 'Color', 'k', 'LineWidth', 0.2);

% right axes: histogram 
ax = subplot(1,2,2);
hist_w = histogram(w_IJ_additive_STDP_record(:,mu_ind+(sd_ind-1)*mu_n),bin_edges);
format_synapse_weight_histogram;
view(90,-90);
ax.XTickLabel = {};

title('\mu=-7ms, \sigma=5ms', 'FontWeight', 'normal');
h_yl = ylabel('Frequency', 'FontSize', 11);

ax.Units = 'Normalized';
ax.Position = ax_pos_col(2,:);
h_yl.Units = 'Normalized';
h_yl.Position = h_yl.Position + [0,0.03,0];