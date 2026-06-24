%% surf_defaults_spike_triplets.m
fig_w = 14; 
fig_h = 8; 
surf_labels = [{'\Delta{}t^{(1)}_{i,j} [ms]'};{'\Delta{}t^{(2)}_{i,j} [ms]'};{'w_{i,j}[M]'}];
surf_x = Dt_pre_mat(:,3:end,1);
surf_y = Dt_pre_mat(:,3:end,2);
surf_view = [20, 30];           % [azimuth, elevation]
surf_xticks = [-T_p:10:-10,-2];
surf_yticks = [2, 10:10:T_n];
surf_zticks = w_min:0.2:w_max;
surf_xlim = [-T_p, -2];
surf_ylim = [2, T_n];
surf_zlim = [w_min, w_max];
pos_adj_ax = [-0.035, 0, 0.025, 0.015];
pos_adj_label = [-0.22,0.07,0; 0.135,0.18,0; 0.03,0.25,0];