%% figure_epsp_with_neurons.m
clearvars;
close all;
clc;

tau_m = 10;
tau_s = 2.5;
K = (4^(4/3))/3;
t_j = 10;

t = 0 : 0.01 : tau_m*5;
t_j_ind = find(t==t_j);

u = zeros(length(t),1);

for k = t_j_ind:length(t)
   u(k) = K * ( exp(-(t(k)-t_j)/tau_m) - exp(-(t(k)-t_j)/tau_s));
end

ymin = -0.2;
ymax = 2.2;

fig_w = 12;
fig_h = 7;

fig_epsp = figure;
set(fig_epsp, 'Color', 'w');
set(fig_epsp, 'Units', 'centimeters');
set(fig_epsp, 'PaperUnits', 'centimeters');
set(fig_epsp, 'Position', [2, 2, fig_w, fig_h]);
set(fig_epsp, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_epsp, 'PaperSize', [fig_w, fig_h]);
set(fig_epsp, 'PaperPositionMode', 'manual');

h_sp(1) = subplot(3,1,[1 2]);
plot(t, u, 'k', 'LineWidth', 1)
line(t_j*[1,1], [ymin,ymax], 'LineStyle', ':', 'Color', 'k');

ylim([ymin, ymax]);

xlabel('Time [ms]');
ylabel('Postsynaptic Potential');

ax_epsp = gca;
ax_epsp.Position(2) = ax_epsp.Position(2) - 0.0;
ax_epsp.Position(4) = ax_epsp.Position(4) + 0.04;
% 
h_sp(2) = subplot(3,1,3);
t_line_j = [4, 4];
t_spike_j = [10];
t_ind_j = {'g'};

t_line_i = [1, 1];
t_spike_i = [];
t_ind_i = {'f-1', 'f', 'f+1', 'f+2'};

%fig_spike_timing = figure;
%hold on;
line([0 50], t_line_j, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_j)
    line(t_spike_j(k)*[1,1], t_line_j+[0, 1.2], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_j(k)-0.2, t_line_j(1)-1.0, 't_{j}'); % ['t^{(',t_ind_j{k},')}_{j}']);
end

line([0 50], t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], t_line_i+[0, 0.6], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)-0.2, t_line_i(1)-1.2, ['t^{(',t_ind_i{k},')}_{i}']);
end

% plot([3 3], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% plot([6 6], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% text(2.8, t_line_i(1)-1.2, 't^{(f)}_{i}');
% text(5.8, t_line_i(1)-1.2, 't^{(f+1)}_{i}');

line([-3.5 -2], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'MarkerSize', 10, 'LineWidth', 1);
line([-3.5 -2], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(-6.0, t_line_j(1), 'j'); %'Presynaptic neuron, j');
text(-5.0, t_line_i(1), 'i'); %'Postsynaptic neuron, i');

axis([-3.5, 50, t_line_i(1)-2, t_line_j(1)+1]);
axis off;

ax_t_line = gca;
ax_t_line.Position(1) = ax_epsp.Position(1) + ax_epsp.Position(3)*-3.5/50;
ax_t_line.Position(3) = ax_epsp.Position(3) - ax_epsp.Position(3)*-3.5/50;

ax_t_line.Position(2) = ax_t_line.Position(2) - 0.12;
ax_t_line.Position(4) = ax_t_line.Position(4) + 0.04;

%% save figure and PDF
file_name = 'fig_ps_epsp';
FT_FIG = '.fig';
FT_PDF = '.pdf';

saveas(fig_epsp,[file_name, FT_FIG]);
disp(['Figure saved as: ', file_name, FT_FIG]);

saveas(fig_epsp,[file_name, FT_PDF]);
disp(['Figure saved as: ', file_name, FT_PDF]);