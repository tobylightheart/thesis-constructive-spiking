%% display_spike_gaussian.m
fig_w = 12;
fig_h = 6;
new_figure_window_resize;

n_disp = 20;
t_disp = [-20.4, 20.4];
mu_ind = 34;
sd_ind = 2;
gen_spike_times_gaussian;

line(mu_Dt_pre(mu_ind)*[1,1], [0,n_disp+1], 'LineStyle', '--', 'Color', [0.7 0.7 0.7]);
for n = 1:n_disp
    line(t_disp, [n,n], 'Color', 'k');
    line(Dt_gaussian(n,1)*[1,1], [n,n+0.5], 'Color', 'k');
end
ylim([-1,n_disp+2]);
xlim(t_disp);
format_spike_axes;