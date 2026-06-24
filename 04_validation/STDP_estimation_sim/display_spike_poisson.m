%% display_spike_poisson.m
fig_w = 12;
fig_h = 6;
new_figure_window_resize;

t_disp = [-20.4, 20.4];
n_disp = 20;
r = 3;
gen_spike_times_poisson;

for n = 1:n_disp
  line(t_disp, [n, n], 'Color', 'k');
  line(Dt_pre(n,1)*[1,1], [n, n+0.5], 'Color', 'k');
  line(Dt_pre(n,2)*[1,1], [n, n+0.5], 'Color', 'k');
end
ylim([-1, n_disp+2]);
xlim(t_disp);
format_spike_axes;