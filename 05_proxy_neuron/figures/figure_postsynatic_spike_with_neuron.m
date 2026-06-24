%% figure_epsp_with_neurons.m
clearvars;
close all;
clc;

tau_m = 10;
tau_s = 2.5;
theta = 500;
K1 = 2;
K2 = 4;
t_i = 10;

t = 0 : 0.01 : tau_m*5;
t_i_ind = find(t==t_i);

u = zeros(length(t),1);

u(1:t_i_ind) = 0:(500/(t_i_ind-1)):500;

for k = t_i_ind:length(t)
   u(k) = theta * (K1* exp(-(t(k)-t_i)/tau_m) ...
	   - K2*(exp(-(t(k)-t_i)/tau_m) - exp(-(t(k)-t_i)/tau_s)));
end

ymin = -600;
ymax = 1200;

fig_w = 12;
fig_h = 8;

fig_spike = figure;
set(fig_spike, 'Color', 'w');
set(fig_spike, 'Units', 'centimeters');
set(fig_spike, 'PaperUnits', 'centimeters');
set(fig_spike, 'Position', [2, 2, fig_w, fig_h]);
set(fig_spike, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_spike, 'PaperSize', [fig_w, fig_h]);
set(fig_spike, 'PaperPositionMode', 'manual');

h_sp(1) = subplot(3,1,[1 2]);
plot(t, u, 'k', 'LineWidth', 1)
line(t_i*[1,1], [ymin,ymax], 'LineStyle', ':', 'Color', 'k');
line([t(1),t(end)], theta*[1,1], 'LineStyle', ':', 'Color', 'k');
line([t(1),t(end)], [0,0], 'LineStyle', '--', 'Color', 'k');

ylim([ymin, ymax]);

xlabel('Time [ms]');
ylabel('Postsynaptic Potential');

ax_ps = gca;
ax_ps.Position(2) = ax_ps.Position(2) - 0.04;
ax_ps.Position(4) = ax_ps.Position(4) + 0.08;

%% subplot: neuron diagram
h_sp(2) = subplot(3,1,3);

t_line_i = [1, 1];
t_spike_i = [10];
t_ind_i = {'f'};

%fig_spike_timing = figure;
%hold on;

line([0 50], t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], t_line_i+[0, 0.4], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)-0.2, t_line_i(1)-0.5, 't_{i}');
end

% plot([3 3], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% plot([6 6], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% text(2.8, t_line_i(1)-1.2, 't^{(f)}_{i}');
% text(5.8, t_line_i(1)-1.2, 't^{(f+1)}_{i}');

line([-2.5,-2,-2], [t_line_i(1)+1.2, t_line_i(1), t_line_i(1)+1.2], ...
  'Color', 'k', 'LineWidth', 1);
line([-2], [t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(-6.0, t_line_i(1)+1.7, 'Current, c(t)'); %'Presynaptic neuron, j');
text(-5.0, t_line_i(1), 'i'); %'Postsynaptic neuron, i');

axis([-3.5, 50, t_line_i(1)-1, t_line_i(1)+2]);
axis off;

ax_t_line = gca;
ax_t_line.Position(1) = ax_ps.Position(1) + ax_ps.Position(3)*-3.5/50;
ax_t_line.Position(3) = ax_ps.Position(3) - ax_ps.Position(3)*-3.5/50;

ax_t_line.Position(2) = ax_t_line.Position(2) - 0.10;
ax_t_line.Position(4) = ax_t_line.Position(4) + 0.04;

%% save figure and PDF
file_name = 'fig_ps_postsynaptic_spike';
FT_FIG = '.fig';
FT_PDF = '.pdf';

saveas(fig_spike,[file_name, FT_FIG]);
disp(['Figure saved as: ', file_name, FT_FIG]);

saveas(fig_spike,[file_name, FT_PDF]);
disp(['Figure saved as: ', file_name, FT_PDF]);