%% display_spike_pairs.m
fig_w = 12;
fig_h = 10;
new_figure_window_resize;

for n = 1:n_pre_dim(1)
    line([-T_p-1, T_n+1], [n, n], 'Color', 'k');
    line([Dt_pre(n,1), Dt_pre(n,1)], [n, n+0.5], 'Color', 'k');
    line([-T_p-1, T_n+1], n_pre_dim(1)+[n, n], 'Color', 'k');
    line([Dt_pre(n_pre_dim(1)+n,2), Dt_pre(n_pre_dim(1)+n,2)], n_pre_dim(1)+[n, n+0.5], 'Color', 'k');
end  
ylim([-1, n_pre_dim(1)*2+2]);
xlim([-T_p-1, T_n+1]);
format_spike_axes;