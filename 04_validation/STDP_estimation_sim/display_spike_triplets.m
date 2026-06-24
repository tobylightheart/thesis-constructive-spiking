%% display_spike_triplets.m
fig_w = 12;
fig_h = 6;
new_figure_window_resize;

for n = 1:20
  line([-T_n-1, T_p+1], [n, n], 'Color', 'k');
  line(Dt_pre_mat(23-n,n+2,1)*[1, 1], [n, n+0.5], 'Color', 'k');
  line(Dt_pre_mat(23-n,n+2,2)*[1, 1], [n, n+0.5], 'Color', 'k');
end 
xlim([-T_n-1, T_p+1]);
ylim([-1, 22]);
format_spike_axes;