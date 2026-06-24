clearvars;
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

t_line_j = [4, 4];
t_spike_j = [1.2, 3, 4, 7];
t_ind_j = {'g-1', 'g', 'g+1', 'g+2'};

t_line_i = [1, 1];
t_spike_i = [0.5, 2.2, 5, 6.2];
t_ind_i = {'f-1', 'f', 'f+1', 'f+2'};

fig_spike_timing = figure;
%hold on;
line([0 8], t_line_j, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_j)
    line(t_spike_j(k)*[1,1], t_line_j+[0, 0.6], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_j(k)-0.2, t_line_j(1)-1.2, ['t^{(',t_ind_j{k},')}_{j}']);
end

line([0 8], t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], t_line_i+[0, 0.6], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)-0.2, t_line_i(1)-1.2, ['t^{(',t_ind_i{k},')}_{i}']);
end

% plot([3 3], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% plot([6 6], t_line_i+[0, 0.6], 'k', 'LineWidth', 1);
% text(2.8, t_line_i(1)-1.2, 't^{(f)}_{i}');
% text(5.8, t_line_i(1)-1.2, 't^{(f+1)}_{i}');

line([-1.5 -1], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'MarkerSize', 10, 'LineWidth', 1);
line([-1.5 -1], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(-6.5, t_line_j(1), 'Presynaptic neuron, j');
text(-6.5, t_line_i(1), 'Postsynaptic neuron, i');

axis([-6.5, 8, t_line_i(1)-2, t_line_j(1)+1]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 3;
set(gca, 'Position', [0.02, 0.02, 0.96, 0.96]);

set(fig_spike_timing, 'Color', 'w');
set(fig_spike_timing, 'Units', 'centimeters');
set(fig_spike_timing, 'PaperUnits', 'centimeters');
set(fig_spike_timing, 'Position', [10, 10, fig_w, fig_h]);
set(fig_spike_timing, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_spike_timing, 'PaperSize', [fig_w, fig_h]);
set(fig_spike_timing, 'PaperPositionMode', 'manual');



%% save figure and print to PDF
% FT_PDF = '.pdf';
% FT_FIG = '.fig';
% file_name_stdp = 'fig_sequential_spikes';
% 
% saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
% disp(['Image saved as "' file_name_stdp FT_FIG '"']);
% 
% saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
% disp(['Image saved as "' file_name_stdp FT_PDF '"']);

%FT_PDF = '-dpdf';
% print(fig_stdp, file_name_stdp, FT_PDF); %, '-r0');
% disp(['Image saved as "' file_name_stdp '.pdf"']);
%    
    