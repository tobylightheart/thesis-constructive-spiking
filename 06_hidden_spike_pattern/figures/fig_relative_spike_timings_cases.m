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

t_range = [0, 8];
T_window = [2, 6];

y_spike = 1;

x_text = -0.2;
y_text = -1.2;

t_line_cases = (4:-1:1)'*[4,4]; %4*[1,1; 2,2; 3,3; 4,4];
num_cases = size(t_line_cases,1);
t_spike_j = [1.2,6.9; 3.3,7.2; 0.9,4.5; 3.6,5.2];
t_ind_j = {'g', 'g+1'};

t_line_i = [0, 0];
t_spike_i = 4;
t_ind_i = {'f'};

fig_spike_timing = figure;

for n = 1:num_cases
    line(t_range, t_line_cases(n,:), 'Color', 'k', 'LineWidth', 1);
    for k = 1:length(t_spike_j(n,:))
        line(t_spike_j(n,k)*[1,1], t_line_cases(n)+[0, y_spike], ...
            'Color', 'k', 'LineWidth', 1);
        text(t_spike_j(n,k)-0.2, t_line_cases(n)+y_text, ...
            ['t^{(',t_ind_j{k},')}_{',num2str(n),'}']);
    end
end

line(t_range, t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], [0,t_line_cases(1,1)+1], 'LineStyle', ':',...
        'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
    line(t_spike_i(k)*[1,1], t_line_i+[0, y_spike], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)+x_text, t_line_i(1)+y_text, ['t^{(',t_ind_i{k},')}_{i}']);
end

line(T_window(1)*[1,1], [0,t_line_cases(1,1)+1], 'LineStyle', ':',...
  'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
text(T_window(1)-0.5, y_text, 't^{(f)}_{i} - T_{+}');

line(T_window(2)*[1,1], [0,t_line_cases(1,1)+1], 'LineStyle', ':',...
  'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
text(T_window(2)-0.5, y_text, 't^{(f)}_{i} + T_{-}');

% minus sign character incompatible? char(hex2dec('2212'))
x_range_ax = [-3,t_range(end)];

for n = 1:num_cases
    line([1*((num_cases-n+1)/num_cases).^3-1.5; -0.5], [t_line_cases(n,1), t_line_i(1)], ...
      'Color', 'k', 'LineWidth', 1);
    text(x_range_ax(1), t_line_cases(n), ['Case ',num2str(n)]);
end
line([1*((num_cases:-1:1)'/num_cases).^3-1.5; -0.5], [t_line_cases(:,1); t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(x_range_ax(1), t_line_i(1), 'Proxy Neuron');

axis([x_range_ax(1), t_range(end), t_line_i(1)-2, t_line_cases(1,1)+1]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 6;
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
% file_name_stdp = 'fig_relative_spike_timing_cases';
% 
% saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
% disp(['Image saved as "' file_name_stdp FT_FIG '"']);
% 
% saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
% disp(['Image saved as "' file_name_stdp FT_PDF '"']);
% 
    