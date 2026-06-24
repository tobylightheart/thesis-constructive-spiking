clear all;
close all;
clc;

FS = 'FontSize';
fs = 10;

FN = 'FontName';
fn = 'Arial'; %'Times New Roman';

FA = 'FontAngle';
fa = 'italic';

FT = '.pdf';

%set(gca, 'FontSize', 12);
%set(gca, 'FontName', 'Times New Roman');

t_line_i = [1, 1];
t_line_j = [4, 4];

fig_spike_timing = figure;
hold on;
plot([0 4], t_line_j, 'k', 'LineWidth', 1);
plot([1.5 1.5], t_line_j+[0, 0.6], 'k', 'LineWidth', 1);
text(1.4, t_line_j(1)-1.2, 't^{(g)}_{j}');

plot([0 4], t_line_i, 'k', 'LineWidth', 1);
plot([2.5 2.5], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
text(2.4, t_line_i(1)-1.2, 't^{(f)}_{i}');

line([1.5 1.5], t_line_j+[0.8, 2], 'LineStyle', ':',...
  'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
line([2.5 2.5], [t_line_i(1)+0.8, t_line_j(1)+2], 'LineStyle', ':',...
  'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
line([1.5 2.5], t_line_j+[2, 2], 'LineWidth', 0.5, 'Color', 'k');
line([1.5 1.5], t_line_j+[1.8, 2.2], 'LineWidth', 0.5, 'Color', 'k');
line([2.5 2.5], t_line_j+[1.8, 2.2], 'LineWidth', 0.5, 'Color', 'k');

text(1.25, t_line_j(1)+3.2, ...
  '\Delta{}t^{(f,g)}_{i,j} = t^{(g)}_{j} - t^{(f)}_{i}');
% minus sign character incompatible? char(hex2dec('2212'))

line([-0.5 -0.3], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'MarkerSize', 10, 'LineWidth', 1);
line([-0.5 -0.3], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(-2.8, t_line_j(1), 'Presynaptic neuron, j');
text(-2.8, t_line_i(1), 'Postsynaptic neuron, i');

axis([-2.8, 4, t_line_i(1)-2, t_line_j(1)+4]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 4;
set(gca, 'Position', [0.02, 0.02, 0.96, 0.96]);

set(fig_spike_timing, 'Color', 'w');
set(fig_spike_timing, 'Units', 'centimeters');
set(fig_spike_timing, 'PaperUnits', 'centimeters');
set(fig_spike_timing, 'Position', [10, 10, fig_w, fig_h]);
set(fig_spike_timing, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_spike_timing, 'PaperSize', [fig_w, fig_h]);
set(fig_spike_timing, 'PaperPositionMode', 'manual');



%% save figure and print to PDF
FT_PDF = '.pdf';
FT_FIG = '.fig';
file_name_stdp = 'fig_relative_spike_timing';

% saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
% disp(['Image saved as "' file_name_stdp FT_FIG '"']);
% 
% saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
% disp(['Image saved as "' file_name_stdp FT_PDF '"']);

    