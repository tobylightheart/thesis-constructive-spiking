%% surf_defaults_spike_pairs.m
fig_w = 14; 
fig_h = 8; 
surf_labels = [{'\Delta{}t_{i,j} [ms]'};{'Iteration, m'};{'w_{i,j}[m]'}];
surf_x1 = Dt_pre_mat(:,1,1);
surf_x2 = Dt_pre_mat(:,2,2);
surf_y1 = 0:5:iter_end;
surf_y2 = surf_y1;
surf_view = [10, 40];           % [azimuth, elevation]
surf_xticks = -T_p:25:T_n;
surf_yticks = 0:10:iter_end;
surf_zticks = w_min:0.2:w_max;
surf_xlim = [-T_p, T_n];
surf_ylim = [0, iter_end];
surf_zlim = [w_min, w_max];
pos_adj_ax = [-0.035, 0.02, 0.025, -0.005];
pos_adj_label = [0,0.02,0; -0.025,-0.125,0; 0.04,0.25,0];