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

t_range = [-40, 200];
T_window = [-50.4, 67.4];

y_spike = 0.8;
y_spike_m = 0.8;
y_pattern_rect = 0;
y_text = -1.0;

x_text = -14.0;
x_text_pattern = -2;
x_text_proxy = -15;
x_text_post = -15;

t_line_proxy = [7, 7];
t_spike_proxy = 35.0;

t_line_post = [3.5, 3.5];
t_spike_post = t_spike_proxy + T_window(2) + 12.0;

% minus sign character incompatible? char(hex2dec('2212'))
x_range_ax = [t_range(1)-80,t_range(end)];

fig_spike_timing = figure;

% pattern rectangles
rectangle('Position', [0,y_pattern_rect,50,1], ...
  'FaceColor', 0.6*ones(3,1), 'LineStyle', 'none');
rectangle('Position', [100,y_pattern_rect,50,1], ...
  'FaceColor', 0.7*ones(3,1), 'LineStyle', 'none');
rectangle('Position', [150,y_pattern_rect,50,1], ...
  'FaceColor', 0.8*ones(3,1), 'LineStyle', 'none');

% pattern times
text(3*x_text_pattern, y_pattern_rect+y_text, '0ms');
text(4*x_text_pattern+50, y_pattern_rect+y_text, '50ms');
text(5*x_text_pattern+100, y_pattern_rect+y_text, '100ms');
text(5*x_text_pattern+150, y_pattern_rect+y_text, '150ms');

% pattern text
text(x_range_ax(1), y_pattern_rect+y_text, 'Pattern Times');

% proxy neuron spike-lines
line(t_range, t_line_proxy(1,:), 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_proxy)
    line(t_spike_proxy(k)*[1,1], t_line_proxy(k,:)+[0, y_spike], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_proxy(k)+x_text_proxy, t_line_proxy(k,1)+y_text, ['t^{(i)}_{proxy}=35.0ms']);
end

% proxy neuron and text
line(t_range(1)-10, t_line_proxy(1), ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(x_range_ax(1), t_line_proxy(1), 'Proxy Neuron');
text(t_spike_proxy+T_window(2)-3, t_line_proxy(k,1)+y_text, 't_{c}');

% eligibility window markings
line(t_spike_proxy+T_window(1)*[1,1], t_line_proxy+[0,y_spike+y_spike_m], 'LineStyle', ':',...
  'LineWidth', 1, 'Color', 0.5*[1,1,1]);
text(t_spike_proxy+T_window(1)*0.5+x_text, t_line_proxy(k,1)+3, '50.4ms');

line(t_spike_proxy+T_window(2)*[1,1], t_line_proxy+[0,y_spike+y_spike_m], 'LineStyle', ':',...
  'LineWidth', 1, 'Color', 0.5*[1,1,1]);
text(t_spike_proxy+T_window(2)*0.5+x_text, t_line_proxy(k,1)+3, '67.4ms');

line(t_spike_proxy+T_window(1)*[1,1], t_line_proxy(1,:)+[1.6,2.4], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy*[1,1], t_line_proxy(1,:)+[1.6,2.4], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy+T_window(2)*[1,1], t_line_proxy(1,:)+[1.6,2.4], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy+T_window, t_line_proxy(1,:)+2*[1,1], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy*[1,1,1]+T_window(1)+[5,0,5], t_line_proxy(1,1)+[1.7,2,2.3], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy*[1,1,1]+[-5,0,-5], t_line_proxy(1,1)+[1.7,2,2.3], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy*[1,1,1]+[5,0,5], t_line_proxy(1,1)+[1.7,2,2.3], ...
  'LineWidth', 1, 'Color', [0,0,0]);
line(t_spike_proxy*[1,1,1]+T_window(2)+[-5,0,-5], t_line_proxy(1,1)+[1.7,2,2.3], ...
  'LineWidth', 1, 'Color', [0,0,0]);

% constructed neuron spike-lines
line(t_range, t_line_post(1,:), 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_post)
    line(t_spike_post(k)*[1,1], t_line_post(k,:)+[0, y_spike], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_post(k)+x_text_post, t_line_post(k,1)+y_text, ['t^{(1)}_{i}=35.0ms+79.4ms']);
end

% constructed neurons and text
line(t_range(1)-10, t_line_post(1), ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(t_range(1)-58, t_line_post(1), 'Neuron i');

axis([x_range_ax(1), t_range(end), y_pattern_rect-2, t_line_proxy(1)+4]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 4.5;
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
file_name_stdp = 'fig_t_proxy_t_post_patterns';

saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
disp(['Image saved as "' file_name_stdp FT_FIG '"']);

saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
disp(['Image saved as "' file_name_stdp FT_PDF '"']);
    