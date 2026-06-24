%% figure_addSTDPec_px_5sp_pos_pct_rate.m
clearvars;
close all;
clc;

MATLAB_version = version;
MATLAB_M = str2num(MATLAB_version(1));

load(fullfile('comp_sim_results_addSTDPec_px_5sp_early_learning.mat'), ...
    'results_test_true_pos_pct', ...
    'results_test_false_pos_rate', ...
    'total_files');

%% create a code-section to allow separate data extraction from cells
n_ec = 0;
true_pos_pct_all_ec = zeros(total_files*12,1);
true_pos_pct_all_ss = zeros(total_files*9,1);
false_pos_rate_all_ec = zeros(total_files*12,1);
false_pos_rate_all_ss = zeros(total_files*9,1);

for k = 1:total_files
  n_post = length(results_test_true_pos_pct{k,1});
  true_pos_pct_all_ec((n_ec(1)+1):(n_ec(1)+n_post)) = ...
        max(results_test_true_pos_pct{k,1},[],2);
  false_pos_rate_all_ec((n_ec(1)+1):(n_ec(1)+n_post)) = ...
        min(results_test_false_pos_rate{k,1},[],2);
  n_ec(1) = n_ec(1)+n_post;
  
  true_pos_pct_all_ss((1+(k-1)*9):(k*9)) = ...
        max(results_test_true_pos_pct{k,2},[],2);
  false_pos_rate_all_ss((1+(k-1)*9):(k*9)) = ...
        min(results_test_false_pos_rate{k,2},[],2);
end
  
true_pos_pct_all_ec = true_pos_pct_all_ec(1:n_ec);
false_pos_rate_all_ec = false_pos_rate_all_ec(1:n_ec);


%%
close all;
clc;

bin_edges_tp = [-0.01, 1e-9, 0.02:0.02:0.98, 1-1e-9, 1.01];
bin_edges_fp = [-0.1, 1e-9, 0.2:0.2:12];
xlim_range_tp = [-0.02, 1.02];
xlim_range_fp = [-0.5, 10.5];

ylim_range_tp = [0.5, 1000];
ylim_range_fp = [0.5, 1000];

fig_h = 8;
fig_w = 12;

fig_tp = figure;
set(fig_tp, 'Color', 'w');
set(fig_tp, 'Units', 'centimeters');
set(fig_tp, 'PaperUnits', 'centimeters');
set(fig_tp, 'Position', [10, 2, fig_w, fig_h]);
set(fig_tp, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_tp, 'PaperSize', [fig_w, fig_h]);
set(fig_tp, 'PaperPositionMode', 'manual');

if MATLAB_M >= 9
  subplot(2,1,1);
  h_tp_ss = histogram(true_pos_pct_all_ss,bin_edges_tp);
  h_tp_ss.FaceColor = 0.2*ones(3,1);
  h_tp_ss.FaceAlpha = 1;
  ax_tp_ss = gca;
  ax_tp_ss.XTickLabels = [];
  ax_tp_ss.YScale = 'log';
  ax_tp_ss.YTick = [1,10,100,1000];
  ax_tp_ss.YGrid = 'on';
  
  ylim(ylim_range_tp);
  xlim(xlim_range_tp);  
else

  [tp_ss, bc_tp_ss] = hist(true_pos_pct_all_ss,bin_edges_tp);
  ax_tp_ss = subplot(2,1,1);
  h_tp_ss = bar(bin_edges_tp, tp_ss);

  ylim(ylim_range_tp);
  xlim(xlim_range_tp);

  set(ax_tp_ss, 'XTickLabel', []);
  set(ax_tp_ss, 'YScale', 'log');
  set(ax_tp_ss, 'YTick', [1,10,100,1000]);
  set(ax_tp_ss, 'YGrid', 'on');

  set(h_tp_ss, 'BarWidth', 2);
  set(h_tp_ss, 'BaseValue', 0.5);
  set(h_tp_ss, 'FaceColor', 0.2*ones(3,1));
end

legend(ax_tp_ss, 'Predefined', 'Location', 'NorthWest');
%xlabel('Test True Positives [%]');
ylabel('Neurons');


% fig_tp_ss = figure;
% set(fig_tp_ss, 'Color', 'w');
% set(fig_tp_ss, 'Units', 'centimeters');
% set(fig_tp_ss, 'PaperUnits', 'centimeters');
% set(fig_tp_ss, 'Position', [42, 1.5, fig_w, fig_h]);
% set(fig_tp_ss, 'PaperPosition', [0, 0, fig_w, fig_h]);
% set(fig_tp_ss, 'PaperSize', [fig_w, fig_h]);
% set(fig_tp_ss, 'PaperPositionMode', 'manual');

if MATLAB_M >= 9
  subplot(2,1,2);
  h_tp_ec = histogram(true_pos_pct_all_ec,bin_edges_tp);
  h_tp_ec.FaceColor = 0.5*ones(3,1);
  h_tp_ec.FaceAlpha = 1;
  ax_tp_ec = gca;
  ax_tp_ec.YScale = 'log';
  ax_tp_ec.YTick = [1,10,100,1000];
  ax_tp_ec.YGrid = 'on';
  
  ylim(ylim_range_tp);
  xlim(xlim_range_tp);

else
  [tp_ec, bc_tp_ec] = hist(true_pos_pct_all_ec,bin_edges_tp);
  ax_tp_ec = subplot(2,1,2);
  h_tp_ec = bar(bc_tp_ec, tp_ec);

  xlim(xlim_range_tp);
  ylim(ylim_range_tp);

  set(ax_tp_ec, 'YScale', 'log');
  set(ax_tp_ec, 'YTick', [1,10,100,1000]);
  set(ax_tp_ec, 'YGrid', 'on');

  set(h_tp_ec, 'BarWidth', 2);
  set(h_tp_ec, 'BaseValue', 0.5);
  set(h_tp_ec, 'FaceColor', 0.5*ones(3,1));
end

legend(ax_tp_ec, 'Constructed', 'Location', 'NorthWest');
xlabel('True Positives [%]');
ylabel('Neurons');

if MATLAB_M >= 9
  ax_tp_ss.Position = ax_tp_ss.Position + [0,0.01,0.04,0.03];
  ax_tp_ec.Position = ax_tp_ec.Position + [0,0.04,0.04,0.03];
else
  set(ax_tp_ss, 'Position', get(ax_tp_ss, 'Position') + [0,-0.03,0,0.03]);
  set(ax_tp_ec, 'Position', get(ax_tp_ec, 'Position') + [0,0,0,0.03]);
end

%% false positives figure
fig_fp = figure;
set(fig_fp, 'Color', 'w');
set(fig_fp, 'Units', 'centimeters');
set(fig_fp, 'PaperUnits', 'centimeters');
set(fig_fp, 'Position', [14, 1, fig_w, fig_h]);
set(fig_fp, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(fig_fp, 'PaperSize', [fig_w, fig_h]);
set(fig_fp, 'PaperPositionMode', 'manual');

if MATLAB_M >= 9
  subplot(2,1,1);
  h_fp_ss = histogram(false_pos_rate_all_ss,bin_edges_fp);
  h_fp_ss.FaceColor = 0.2*ones(3,1);
  h_fp_ss.FaceAlpha = 1;
  ax_fp_ss = gca;
  ax_fp_ss.XTickLabels = [];
  ax_fp_ss.YScale = 'log';
  ax_fp_ss.YTick = [1,10,100,1000];
  ax_fp_ss.YGrid = 'on';
  
  xlim(xlim_range_fp);
  ylim(ylim_range_fp);

else
  [fp_ss, bc_fp_ss] = hist(false_pos_rate_all_ss,bin_edges_fp);
  ax_fp_ss = subplot(2,1,1);
  h_fp_ss = bar(bc_fp_ss,fp_ss);

  xlim(xlim_range_fp);
  ylim(ylim_range_fp);

  set(ax_fp_ss, 'XTickLabel', []);
  set(ax_fp_ss, 'YScale', 'log');
  set(ax_fp_ss, 'YTick', [1,10,100,1000]);
  set(ax_fp_ss, 'YGrid', 'on');

  set(h_fp_ss, 'BarWidth', 20);
  set(h_fp_ss, 'BaseValue', 0.5);
  set(h_fp_ss, 'FaceColor', 0.2*ones(3,1));

end

legend(ax_fp_ss, 'Predefined', 'Location', 'NorthWest');
%xlabel('Test False Positives [Hz]');
ylabel('Neurons');

% fig_fp_ss = figure;
% set(fig_fp_ss, 'Color', 'w');
% set(fig_fp_ss, 'Units', 'centimeters');
% set(fig_fp_ss, 'PaperUnits', 'centimeters');
% set(fig_fp_ss, 'Position', [46, 0.5, fig_w, fig_h]);
% set(fig_fp_ss, 'PaperPosition', [0, 0, fig_w, fig_h]);
% set(fig_fp_ss, 'PaperSize', [fig_w, fig_h]);
% set(fig_fp_ss, 'PaperPositionMode', 'manual');

if MATLAB_M >= 9
  subplot(2,1,2);
  h_fp_ec = histogram(false_pos_rate_all_ec,bin_edges_fp);
  h_fp_ec.FaceColor = 0.5*ones(3,1);
  h_fp_ec.FaceAlpha = 1;
  ax_fp_ec = gca;
  ax_fp_ec.YScale = 'log';
  ax_fp_ec.YTick = [1,10,100,1000];
  ax_fp_ec.YGrid = 'on';
  
  xlim(xlim_range_fp);
  ylim(ylim_range_fp);

else
  ax_fp_ec = subplot(2,1,2);
  [fp_ec, bc_fp_ec] =  hist(false_pos_rate_all_ec,bin_edges_fp);
  h_fp_ec = bar(bc_fp_ec,fp_ec);

  xlim(xlim_range_fp);
  ylim(ylim_range_fp);

  set(ax_fp_ec, 'YScale', 'log');
  set(ax_fp_ec, 'YTick', [1,10,100,1000]);
  set(ax_fp_ec, 'YGrid', 'on');

  set(h_fp_ec, 'BarWidth', 20);
  set(h_fp_ec, 'BaseValue', 0.5);
  set(h_fp_ec, 'FaceColor', 0.5*ones(3,1));
  
end

legend(ax_fp_ec, 'Constructed', 'Location', 'NorthEast');
xlabel('False Positives [Hz]');
ylabel('Neurons');

% ax_fp_ss.Position = ax_fp_ss.Position + [0,-0.03,0,0.03];
% ax_fp_ec.Position = ax_fp_ec.Position + [0,0,0,0.03];
set(ax_fp_ss, 'Position', get(ax_fp_ss, 'Position') + [0,0.01,0.04,0.03]);
set(ax_fp_ec, 'Position', get(ax_fp_ec, 'Position') + [0,0.04,0.04,0.03]);

%% save figure and print to PDF
FT_PDF = '.pdf';
FT_FIG = '.fig';
file_name_tp = 'fig_cspd_px_5sp_true_pos_ep';
file_name_fp = 'fig_cspd_px_5sp_false_pos_ep';

saveas(fig_tp, [file_name_tp FT_FIG]);
disp(['Image saved as "' file_name_tp FT_FIG '"']);
saveas(fig_fp, [file_name_fp FT_FIG]);
disp(['Image saved as "' file_name_fp FT_FIG '"']);

saveas(fig_tp, [file_name_tp FT_PDF]);
disp(['Image saved as "' file_name_tp FT_PDF '"']);
saveas(fig_fp, [file_name_fp FT_PDF]);
disp(['Image saved as "' file_name_fp FT_PDF '"']);

