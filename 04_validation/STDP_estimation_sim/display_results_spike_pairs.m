%% display_results_spike_pairs.m
surf_defaults_spike_pairs;

% figure: synapses updated with additive STDP
new_figure_window_resize;
fig_addSTDP = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Additive STDP';
surf_z1 = reshape(w_IJ_additive_STDP_record(1:n_pre_dim(1),1:5:(iter_end+1)),[25,11])';
surf_z2 = reshape(w_IJ_additive_STDP_record(n_pre_dim(1)+(1:n_pre_dim(1)),1:5:(iter_end+1)),[25,11])';
display_synapse_weight_surf_spike_pairs;

% figure: synapses updated with multiplicative STDP
new_figure_window_resize;
fig_mSTDP = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Multiplicative STDP';
surf_z1 = reshape(w_IJ_multiplicative_STDP_record(1:n_pre_dim(1),1:5:(iter_end+1)),[25,11])';
surf_z2 = reshape(w_IJ_multiplicative_STDP_record(n_pre_dim(1)+(1:n_pre_dim(1)),1:5:(iter_end+1)),[25,11])';
surf_z1_mSTDP = surf_z1;
surf_z2_mSTDP = surf_z2;
display_synapse_weight_surf_spike_pairs;

% synapses constructed with multiplicative STDP continuous approximation
new_figure_window_resize;
fig_mSTDP_continuous = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Continuous-m Approximation';
surf_labels{3} = 'w^{c}_{i,j}[m]';
surf_z1 = reshape(w_IJ_c_multiplicative_STDP_continuous(1:n_pre_dim(1),1:5:(iter_end+1)),[25,11])';
surf_z2 = reshape(w_IJ_c_multiplicative_STDP_continuous(n_pre_dim(1)+(1:n_pre_dim(1)),1:5:(iter_end+1)),[25,11])';
surf_z1_mSTDP_continuous = surf_z1;
surf_z2_mSTDP_continuous = surf_z2;
display_synapse_weight_surf_spike_pairs;
yl_pos = h_label(2).Position;

% synapses constructed with additive STDP prediction
figure(fig_addSTDP);
ax = subplot(1,2,2);                % right axes in figure
surf_title = 'Construction';
surf_z1 = reshape(w_IJ_c_additive_STDP(1:n_pre_dim(1),1:5:(iter_end+1)),[25,11])';
surf_z2 = reshape(w_IJ_c_additive_STDP(n_pre_dim(1)+(1:n_pre_dim(1)),1:5:(iter_end+1)),[25,11])';
pos_adj_ax = [0.015, 0.02, 0.025, -0.005];
display_synapse_weight_surf_spike_pairs;

% synapses constructed with multiplicative STDP prediction
figure(fig_mSTDP);
ax = subplot(1,2,2);                % right axes in figure
surf_z1 = reshape(w_IJ_c_multiplicative_STDP(1:n_pre_dim(1),1:5:(iter_end+1)),[25,11])';
surf_z2 = reshape(w_IJ_c_multiplicative_STDP(n_pre_dim(1)+(1:n_pre_dim(1)),1:5:(iter_end+1)),[25,11])';
display_synapse_weight_surf_spike_pairs;

% residual error from multiplicative STDP continuous approximation
figure(fig_mSTDP_continuous);
ax = subplot(1,2,2);                % right axes in figure
surf_title = 'Residual Error';
surf_labels{3} = 'e_{i,j}[m] (\times{}10^{-3})';
surf_z1 = (surf_z1_mSTDP_continuous - surf_z1_mSTDP) * 1e3;
surf_z2 = (surf_z2_mSTDP_continuous - surf_z2_mSTDP) * 1e3;
surf_view(1) = -10; 
pos_adj_label = [0,0.02,0; -0.1,0,0; 0.08,0.12,0];
display_synapse_weight_surf_spike_pairs;
h_label(2).HorizontalAlignment = 'left';
h_label(2).Position(2) = yl_pos(2);
zlim auto;
zticks('auto');