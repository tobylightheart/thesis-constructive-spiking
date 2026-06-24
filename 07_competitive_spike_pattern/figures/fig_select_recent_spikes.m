clearvars;
close all;
clc;

rng(2);

FS = 'FontSize';
fs = 12;

FN = 'FontName';
fn = 'Arial'; %'Times New Roman';

FA = 'FontAngle';
fa = 'italic';

FT = '.pdf';

%set(gca, 'FontSize', 12);
%set(gca, 'FontName', 'Times New Roman');

t_limits = [0, 8];
t_range = t_limits(2)-t_limits(1);

y_spike = 1;

x_text = -0.2;
y_text_i = -2.0;
y_text_j = 2.5;

t_line_pre = (8:-1:1)'*[4,4]; %4*[1,1; 2,2; 3,3; 4,4];
n_pre = size(t_line_pre,1);

t_spike_j = inf(n_pre,round(t_range)+1);
t_spike_j_prob = 0.7*rand(n_pre,1);
t_spike_j_count = zeros(n_pre,1);
for t = 1:round(t_range)+1
	f = rand(n_pre,1) < t_spike_j_prob;
	t_spike_j_count = t_spike_j_count + f;
	for k = find(f)'
		t_spike_j(k,t_spike_j_count(k)) = t+randn/2.2-0.5;
	end
end
t_ind_j = {'g', 'g+1'};

t_line_i = [0, 0];
t_spike_i = 4.5;
t_ind_i = {'f'};

recent_spikes = max(t_spike_j.*(t_spike_j < t_spike_i),[],2);
[recent_spikes, recent_spikes_j] = sort(recent_spikes,'descend');
recent_select_num = 7;

fig_spike_timing = figure;

for n = 1:n_pre
    line(t_limits, t_line_pre(n,:), 'Color', 'k', 'LineWidth', 1);
    for k = 1:length(t_spike_j(n,:))
        line(t_spike_j(n,k)*[1,1], t_line_pre(n)+[0, y_spike], ...
            'Color', 'k', 'LineWidth', 1);
%         text(t_spike_j(n,k)-0.2, t_line_pre(n)+y_text, ...
%             ['t^{(',t_ind_j{k},')}_{',num2str(n),'}']);
    end
end

line(t_limits, t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], [0,t_line_pre(1,1)+1], 'LineStyle', ':',...
        'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);
    line(t_spike_i(k)*[1,1], t_line_i+[0, y_spike], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)+x_text, t_line_i(1)+y_text_i, ['t^{(',t_ind_i{k},')}_{proxy}']);
end

line(t_spike_i*[1,1], [0,t_line_pre(1,1)+1], 'LineStyle', ':',...
  'LineWidth', 0.5, 'Color', 0.5*[1,1,1]);

rank_text = [{'1st'};{'2nd'};{'3rd'};{'4th'};{'5th'};{'6th'};{'7th'}];
for n = 1:recent_select_num
	text(recent_spikes(n)+x_text, t_line_pre(recent_spikes_j(n))+y_text_j, ...
		rank_text{n});
end

% minus sign character incompatible? char(hex2dec('2212'))
x_range_ax = [-3,t_limits(end)];

for n = 1:n_pre
    line([1.5*((n_pre-n+1)/n_pre).^3-2.0; -0.5], [t_line_pre(n,1), t_line_i(1)], ...
      'Color', 'k', 'LineWidth', 1);
    text(x_range_ax(1), t_line_pre(n), ['j = ',num2str(n)]);
end
line([1.5*((n_pre:-1:1)'/n_pre).^3-2.0; -0.5], [t_line_pre(:,1); t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(x_range_ax(1), t_line_i(1), 'n_{proxy}');

axis([x_range_ax(1), t_limits(end), t_line_i(1)-2, t_line_pre(1,1)+1]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 8;
set(gca, 'Position', [0.02, 0.05, 0.96, 0.88]);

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
file_name_stdp = 'fig_select_recent_spikes';

saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
disp(['Image saved as "' file_name_stdp FT_FIG '"']);

saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
disp(['Image saved as "' file_name_stdp FT_PDF '"']);
