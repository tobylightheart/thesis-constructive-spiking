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

t_range = [0,8];

t_line_j = [3, 3];
t_spike_j = [0.5, 2.3, 3.6, 5.1]; %[1.5, 3, 4.1, 7.1];
t_ind_j = {'g-1', 'g', 'g+1', 'g+2'};

t_line_i = [0.5, 0.5];
t_spike_i = [1.6, 2.7, 5.5, 6.8]; %[0.5, 1.9, 4.7, 6.5];
t_ind_i = {'f-1', 'f', 'f+1', 'f+2'};

w_line_0 = [4.5, 8.5];
w_range = w_line_0(2)-w_line_0(1);
w_t0 = [0.5, 0];

A = 0.5;
tau = 1;

Dt = bsxfun(@minus, t_spike_j', t_spike_i);
tsj_temp = t_spike_j;
tsi_temp = t_spike_i;

Dt_pos = Dt;
Dt_pos(Dt>0) = Dt(Dt>0);
Dt_pos(Dt<0) = inf;
[Dt_pos_m, Dt_pos_i] = min(Dt_pos,[],2);
tsj_temp(Dt_pos_m==inf) = [];
Dt_pos_i(Dt_pos_m==inf) = [];
Dt_pos_m(Dt_pos_m==inf) = [];

Dt_neg = Dt;
Dt_neg(Dt<0) = Dt(Dt<0);
Dt_neg(Dt>0) = -inf;
[Dt_neg_m, Dt_neg_i] = max(Dt_neg,[],1);
tsi_temp(Dt_neg_m==-inf) = [];
Dt_neg_i(Dt_neg_m==-inf) = [];
Dt_neg_m(Dt_neg_m==-inf) = [];

Dw_neg = [-A*exp(-Dt_pos_m/tau), tsj_temp'];
Dw_pos = [A*exp(Dt_neg_m'/tau), tsi_temp'];

Dw_neg([false; Dt_pos_i(2:end) == Dt_pos_i(1:end-1)],:) = [];
Dw_pos([false; Dt_neg_i(2:end)' == Dt_neg_i(1:end-1)'],:) = [];

Dw = sortrows([Dw_neg; Dw_pos],2);
w_t = [cumsum([w_t0(1);Dw(:,1)]), [w_t0(2); Dw(:,2)]];

fig_spike_timing = figure;
%hold on;
line(t_range, t_line_j, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_j)
    line(t_spike_j(k)*[1,1], t_line_j+[0, 0.6], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_j(k)-0.2, t_line_j(1)-0.8, ['t^{(',t_ind_j{k},')}_{j}']);
end

line(t_range, t_line_i, 'Color', 'k', 'LineWidth', 1);
for k = 1:length(t_spike_i)
    line(t_spike_i(k)*[1,1], t_line_i+[0, 0.6], ...
        'Color', 'k', 'LineWidth', 1);
    text(t_spike_i(k)-0.2, t_line_i(1)-0.8, ['t^{(',t_ind_i{k},')}_{i}']);
end

line([0,8], w_line_0(1)*[1,1], 'LineStyle', ':', 'Color', 'k');
line([0,8], w_line_0(2)*[1,1], 'LineStyle', ':', 'Color', 'k');
text(-1.2, w_line_0(1), 'w_{min}');
text(-1.2, w_line_0(2), 'w_{max}');
text(-1.2, w_t(1,1)*w_range+w_line_0(1), 'w_{i,j}(t)');

if size(w_t,2)>1
    for k = 1:length(w_t)-1
        line([w_t(k,2),w_t(k+1,2)], ...
            [w_t(k,1),w_t(k,1)]*w_range+w_line_0(1), ...
            'Color', 'k', 'LineWidth', 1)
    end
    line([w_t(end,2),t_range(2)], ...
        [w_t(end,1),w_t(end,1)]*w_range+w_line_0(1), ...
        'Color', 'k', 'LineWidth', 1)
    for k = 1:length(w_t)-1
        line([w_t(k+1,2),w_t(k+1,2)], ...
            [w_t(k,1),w_t(k+1,1)]*w_range+w_line_0(1), ...
            'Color', 'k', 'LineWidth', 1)
    end
end

line([-1.5 -1], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'MarkerSize', 10, 'LineWidth', 1);
line([-1.5 -1], [t_line_j(1), t_line_i(1)], ...
  'Color', 'k', 'Marker', 'o', 'MarkerSize', 10, 'MarkerFaceColor', 'w',...
  'LineWidth', 2, 'LineStyle', 'none');
text(-6.5, t_line_j(1), 'Presynaptic neuron, j');
text(-6.5, t_line_i(1), 'Postsynaptic neuron, i');

axis([-6.5, 8, t_line_i(1)-2, w_line_0(2)+0.2]); %t_line_j(1)+1]);
axis off;

ax_t_line = gca;
%set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.05, 0, 0]); 

fig_w = 12;
fig_h = 5;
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
file_name_stdp = 'fig_sequential_spikes_stdp';

saveas(fig_spike_timing, [file_name_stdp FT_FIG]);
disp(['Image saved as "' file_name_stdp FT_FIG '"']);

saveas(fig_spike_timing, [file_name_stdp FT_PDF]);
disp(['Image saved as "' file_name_stdp FT_PDF '"']);

%FT_PDF = '-dpdf';
% print(fig_stdp, file_name_stdp, FT_PDF); %, '-r0');
% disp(['Image saved as "' file_name_stdp '.pdf"']);
%    
    