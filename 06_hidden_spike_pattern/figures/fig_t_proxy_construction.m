clearvars;
close all;
clc;

FS = 'FontSize';
fs = 12;

FN = 'FontName';
fn = 'Arial'; %'Times New Roman';

FA = 'FontAngle';
fa = 'italic';

FT = '.pdf';

%set(gca, 'FontSize', 12);
%set(gca, 'FontName', 'Times New Roman');

t_range = [-80, 100];
T_window = [-50.4, 67.4];

y_spike = 0.8;
y_spike_m = 0.8;

x_text = -14.0;
x_text_proxy = -5;
y_text = -1.0;

t_line_i = [0, 0];
t_spike_i = 0;
t_ind_i = {''};

fig_spike_timing = figure;

rectangle('Position', [0,0,T_window(2),y_spike/2], ...
  'FaceColor', 0.7*ones(3,1), 'LineStyle', 'none');

line(t_range, t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], t_line_i+[0, y_spike], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)+x_text_proxy, t_line_i(1)+y_text, ['t_{proxy}']);
end

line(T_window(1)*[1,1], [0,y_spike+y_spike_m], 'LineStyle', ':',...
  'LineWidth', 1, 'Color', 0.5*[1,1,1]);
text(T_window(1)+x_text, y_text, 't_{proxy} - T_{+}');

line(T_window(2)*[1,1], [0,y_spike+y_spike_m], 'LineStyle', ':',...
  'LineWidth', 1, 'Color', 0.5*[1,1,1]);
text(T_window(2)+x_text, y_text, 't_{proxy} + T_{-}');

% minus sign character incompatible? char(hex2dec('2212'))
x_range_ax = [t_range(1)-65,t_range(end)];

line(t_range(1)-10, t_line_i(1), ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(x_range_ax(1), t_line_i(1), 'Proxy Neuron');

axis([x_range_ax(1), t_range(end), t_line_i(1)-2, y_spike+y_spike_m+0.4]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 1.8;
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
file_name_stdp = 'fig_t_proxy_construction';

saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
disp(['Image saved as "' file_name_stdp FT_FIG '"']);

saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
disp(['Image saved as "' file_name_stdp FT_PDF '"']);

    