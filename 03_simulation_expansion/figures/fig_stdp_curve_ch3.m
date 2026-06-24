clearvars;
%close all;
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

all_dS = [];

a_n = -0.01;
a_p = 0.01;
tau_n = 20;
tau_p = 20;

t = -100:0.01:100;
ds = zeros(size(t));
all_dS(t<0) = a_p*exp( t(t<0)/tau_p );
all_dS(t>=0) = a_n*exp( -t(t>=0)/tau_n );

fig_stdp = figure;
ax_stdp = subplot(4,1,1:3);
hold off;
plot([-53.2 53.7], [0 0], ... ':',
  'Color', [0.6 0.6 0.6], 'LineWidth', 1);

hold on;
plot([0 0], [-0.0104 0.0105], ... '--',
  'Color', [0.6 0.6 0.6], 'LineWidth', 1);

plot(t(t<0), all_dS(t<0), 'k', 'LineWidth', 1.5);
plot(t(t>=0), all_dS(t>=0), 'k', 'LineWidth', 1.5);
plot(0,a_p,'ok','MarkerSize',6, 'LineWidth', 1);
plot(0,a_n,'.k','MarkerSize',12, 'LineWidth', 1);

plot([-15 -15], [-0.011, all_dS(t==-15)], '--', ...
  'Color', [0.6 0.6 0.6], 'LineWidth', 1);
plot(-15, all_dS(t==-15), 'o', 'MarkerSize', 6, ...
  'Color', [0.6 0.6 0.6], 'LineWidth', 1);

axis([-55 55 -0.011 0.011]);

ax_stdp = gca;

set(ax_stdp, 'LineWidth', 1);
set(ax_stdp, 'XTick', -50:25:50);
set(ax_stdp, 'YTick', -0.010:0.005:0.010);

set(ax_stdp, FS, fs, FN, fn);
%title('STDP Weight Adaptation', FN, fn, FS, fs);
h_yl = ylabel('\Delta{}w_{i,j}', FN, fn, FS, fs);
h_xl = xlabel('\Delta{}t^{(f,g)}_{i,j} [ms]', FN, fn, FS, fs);

ax_t_line = subplot(4,1,4);
hold on;
plot([-55 55], [1 1], 'k', 'LineWidth', 1);
plot([0 0], [1 2], 'k', 'LineWidth', 1);
text(-1, -0.5, 't^{(f)}_{i}');

plot([-55 55], [4 4], 'k', 'LineWidth', 1);
plot([-15 -15], [4 5], 'k', 'LineWidth', 1);
text(-16, 2.5, 't^{(g)}_{j}');

axis([-55 55 -1 5]);
axis off;

set(ax_stdp, 'Position', get(ax_stdp, 'Position') + [0, 0.025, 0, 0.025]); 
set(ax_t_line, 'Position', get(ax_t_line, 'Position') + [0, -0.08, 0, 0.03]); 
set(h_yl, 'Position', get(h_yl, 'Position') + [0.01, 0, 0]); 

fig_w = 12;
fig_h = 9;

set(fig_stdp, 'Color', 'w');
set(fig_stdp, 'Units', 'centimeters');
set(fig_stdp, 'PaperUnits', 'centimeters');
set(fig_stdp, 'Position', [10, 10, fig_w, fig_h]);
set(fig_stdp, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_stdp, 'PaperSize', [fig_w, fig_h]);
set(fig_stdp, 'PaperPositionMode', 'manual');

%% save figure and print to PDF
FT_PDF = '.pdf';
FT_FIG = '.fig';
file_name_stdp = 'fig_stdp_curve_ch3';

saveas(fig_stdp, [file_name_stdp FT_FIG]);
disp(['Image saved as "' file_name_stdp FT_FIG '"']);

saveas(fig_stdp, [file_name_stdp FT_PDF]);
disp(['Image saved as "' file_name_stdp FT_PDF '"']);

%FT_PDF = '-dpdf';
% print(fig_stdp, file_name_stdp, FT_PDF); %, '-r0');
% disp(['Image saved as "' file_name_stdp '.pdf"']);
%    
    