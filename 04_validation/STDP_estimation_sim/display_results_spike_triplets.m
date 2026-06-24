%% display_results_spike_triplets.m
surf_defaults_spike_triplets;

% synapses updated with additive STDP
new_figure_window_resize;
fig_addSTDP = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Additive STDP';
surf_z = reshape(w_IJ_additive_STDP_record(2*n_pre_dim(1)+1:end,end), n_pre_dim(1)*[1,1]);
display_synapse_weight_surf_spike_triplets;

% synapses updated with multiplicative STDP
new_figure_window_resize;
fig_mSTDP = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Multiplicative STDP';
surf_z = reshape(w_IJ_multiplicative_STDP_record(2*n_pre_dim(1)+1:end,end), n_pre_dim(1)*[1,1]);
surf_z_mSTDP = surf_z;
display_synapse_weight_surf_spike_triplets;

% synapses constructed with multiplicative STDP continuous approximation
new_figure_window_resize;
fig_mSTDP_continuous = fig;
ax = subplot(1,2,1);                % left axes in figure
surf_title = 'Continuous-m Approximation';
surf_labels{3} = 'w^{c}_{i,j}[m]';
surf_z = reshape(w_IJ_c_multiplicative_STDP_continuous(2*n_pre_dim(1)+1:end,end), n_pre_dim(1)*[1,1]);
surf_z_mSTDP_continuous = surf_z;
display_synapse_weight_surf_spike_triplets;

% synapses constructed with additive STDP prediction
figure(fig_addSTDP);
ax = subplot(1,2,2);                % right axes in figure
surf_title = 'Construction';
surf_z = reshape(w_IJ_c_additive_STDP(2*n_pre_dim(1)+1:end,end), n_pre_dim(1)*[1,1]);
pos_adj_ax = [0.006, 0, 0.025, 0.015]; 
display_synapse_weight_surf_spike_triplets;

% synapses constructed with multiplicative STDP prediction
figure(fig_mSTDP);
ax = subplot(1,2,2);                % right axes in figure
surf_z = reshape(w_IJ_c_multiplicative_STDP(2*n_pre_dim(1)+1:end,end), n_pre_dim(1)*[1,1]);
display_synapse_weight_surf_spike_triplets;

% residual error from multiplicative STDP continuous approximation
figure(fig_mSTDP_continuous);
ax = subplot(1,2,2);                % right axes in figure
surf_title = 'Residual Error';
surf_labels{3} = 'e_{i,j}[m] (\times{}10^{-3})';
surf_z = (surf_z_mSTDP_continuous - surf_z_mSTDP) * 1e3;
surf_view(1) = 110; 
pos_adj_label = [0.15,0.115,0; -0.22,0.132,0; 0.06,0.20,0];
display_synapse_weight_surf_spike_triplets;
h_label(1).Rotation = 90;
h_label(2).Rotation = 0;
zlim auto;
zticks('auto');