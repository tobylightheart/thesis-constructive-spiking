% spike-timing noise simulation (Gaussian)
%  additive STDP (addSTDP)
%  multiplicative STDP (mSTDP)
%  addSTDP constructive approximation
%  mSTDP constructive approximation

clearvars;
close all;
clc;

save_figures = false;
save_mean_weights_figs = true;

load('rng_state.mat');
rng(rng_state);

date_tag = datestr(now,'_yyyymmdd_HHMMSS');

%% simulation parameters
n_pre = 10e5;   % number of presynaptic neurons

n_post_astdp = 1; % number of postsynaptic neurons with addSTDP
n_post_mstdp = 1; % number of postsynaptic neurons with mSTDP

n_post_c = 0; % initial number of postsynaptic neurons constructed

w_max = 1;    % maximum synapse weight
w_min = 0;    % minimum synapse weight
w_mu = (w_max-w_min)/2; % initial weight mean
w_0 = w_mu*ones(n_pre,1);

% STDP parameters (additive and multiplicative)
A_p = 0.015;
A_n = 0.015;
STDP_tau = 20;

% Spike-Timing-Dependent Construction parameters
T_p = 2.5*STDP_tau;
T_n = 2.5*STDP_tau;

% neuron activity
sd_Dt_pre = [1 2 5]; %[0.2 0.5 1 2]; % 2 3 5];
sd_n = size(sd_Dt_pre,2);

mu_start = -40;
mu_end = 40;
mu_step = 1;

mu_Dt_pre = mu_start : mu_step : mu_end;
mu_n = size(mu_Dt_pre,2); % odd numbers: even before, zero, even after

iter = 40;    % number of events assumed for construction

w_astdp_record = zeros(n_pre,mu_n,sd_n);
w_astdp_est_record = zeros(n_pre,mu_n,sd_n);

w_mstdp_record = zeros(n_pre,mu_n,sd_n);
w_mstdp_est_record = zeros(n_pre,mu_n,sd_n);
% w_mstdp_est_apx_record = zeros(n_pre,mu_n,sd_n);

%% plot an example of the Gaussian spike pattern
% clc;
% close all;

% change display parameters
FS = 'FontSize';
fs_axis = 10;
fs_label = 11;
FN = 'FontName';
f_name = 'Arial';
FW = 'FontWeight';
fw_title = 'Normal';

cmap_inv_grey = [1:-1/127:0; 1:-1/127:0; 1:-1/127:0;]'; 

ex_min = -20.4;
ex_max = 20.4;
n_ex = 20;
mu_pre = 34;
sd_pre = 2;

Dt_pre = mu_Dt_pre(mu_pre) + sd_Dt_pre(sd_pre)*randn(n_ex,1);

fig_w = 12; %10;
fig_h = 6;

fig_gaussian_spikes = figure;
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

hold on;

plot(mu_Dt_pre(mu_pre)*[1 1], [0 n_ex+1],...
  '--', 'Color', [0.7 0.7 0.7]);

for n = 1:n_ex
  plot([Dt_pre(n,1) Dt_pre(n,1)], [n n+0.5], 'k');
  plot([ex_min ex_max], [n n], 'k');
end 

ylim([-1 n_ex+2]);
xlim([ex_min ex_max]);

set(gca, FS, fs_axis, FN, f_name);
set(gca, 'YTick', [],'YColor', 'w'); %, 'Box', 'Off'); %'XTick', -50:25:50

xlabel('\Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);
ylabel('Presynaptic Neurons', 'Color', 'k', FS, fs_label, FN, f_name);

set(gca,'Position',get(gca,'Position') + [-0.05,0.02,0.1,0.05]);

%%
if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_gaussian_spikes = ['fig_gaussian_spikes' date_tag];

  saveas(fig_gaussian_spikes, [fn_gaussian_spikes FT_FIG]);
  disp(['Image saved as "' fn_gaussian_spikes FT_FIG '"']);

  saveas(fig_gaussian_spikes, [fn_gaussian_spikes FT_PDF]);
  disp(['Image saved as "' fn_gaussian_spikes FT_PDF '"']);
end

%% Iterate through Gaussian standard deviations and means
for sd_pre = 1:sd_n
  for mu_pre = 1:mu_n

    w_astdp = w_0; % initial weight
    w_mstdp = w_0;

    for m = 1:iter

      % create presynaptic neuron spike times
      Dt_pre = mu_Dt_pre(mu_pre) + sd_Dt_pre(sd_pre)*randn(n_pre,1);

      t_p = Dt_pre < 0;
      t_n = Dt_pre >= 0;

      w_astdp(t_p) = min(w_max, w_astdp(t_p) + A_p.*exp(Dt_pre(t_p)/STDP_tau));
      w_astdp(t_n) = max(w_min, w_astdp(t_n) - A_n*exp(-Dt_pre(t_n)/STDP_tau));  

      w_mstdp(t_p) = w_mstdp(t_p) ...
        + (w_max-w_mstdp(t_p)).*A_p.*exp(Dt_pre(t_p)/STDP_tau);    
      w_mstdp(t_n) = w_mstdp(t_n) ...
        + (w_min-w_mstdp(t_n)).*A_n.*exp(-Dt_pre(t_n)/STDP_tau);

    %   w_astdp_record(:, m+1) = w_astdp;
    %   w_mstdp_record(:, m+1) = w_mstdp;    

    end

    w_astdp_record(:,mu_pre,sd_pre) = w_astdp;
    w_mstdp_record(:,mu_pre,sd_pre) = w_mstdp;

    Dt_pre = mu_Dt_pre(mu_pre) + sd_Dt_pre(sd_pre)*randn(n_pre,1);

    t_p = Dt_pre < 0;
    t_n = Dt_pre >= 0;

    % compute the expected weight for aSTDP synapses
    w_astdp_est_record(t_n,mu_pre,sd_pre) = max(w_min, ...
      w_0(t_n) - m * A_n * exp(-Dt_pre(t_n)/STDP_tau));
    w_astdp_est_record(t_p,mu_pre,sd_pre) = min(w_max, ...
      w_0(t_p) + m * A_p * exp(Dt_pre(t_p)/STDP_tau));  

    % compute the expected weight for mSTDP synapses  
    % exact iteration
    w_mstdp_est_record(t_n,mu_pre,sd_pre) = w_min ...
      + (w_0(t_n) - w_min).*(1 - A_n*exp(-Dt_pre(t_n)/STDP_tau)).^m;
    w_mstdp_est_record(t_p,mu_pre,sd_pre) = w_max ...
      + (w_0(t_p) - w_max).*(1 - A_p*exp(Dt_pre(t_p)/STDP_tau)).^m;  

  end %mu_pre_delay for-loop
end %sd_pre_delay for-loop

%% divide synapse weights into distributions

% The last bin is only the last bin edge value
bin_step = 0.02;
bin_weight_edges = 0 : bin_step : 1;
bin_weight_edges(1) = bin_weight_edges(1) - bin_step;
bin_weight_edges(end) = bin_weight_edges(end) + bin_step;
bin_edges = [{bin_weight_edges} {mu_Dt_pre-mu_Dt_pre}];

n_bins = size(bin_edges{1},2)-1;

w_astdp_hist_map = zeros(mu_n, n_bins, sd_n);
w_mstdp_hist_map = zeros(mu_n, n_bins, sd_n);

w_astdc_hist_map = zeros(mu_n, n_bins, sd_n);
w_mstdc_hist_map = zeros(mu_n, n_bins, sd_n);

for sd_pre = 1:sd_n
  for mu_pre = 1:mu_n

    w_astdp_count = histcounts(w_astdp_record(:,mu_pre,sd_pre),bin_edges{1});
    w_mstdp_count = histcounts(w_mstdp_record(:,mu_pre,sd_pre),bin_edges{1});

    w_astdc_count = ...
      histcounts(w_astdp_est_record(:,mu_pre+((sd_pre-1)*mu_n)),bin_edges{1});
    w_mstdc_count = ...
      histcounts(w_mstdp_est_record(:,mu_pre+((sd_pre-1)*mu_n)),bin_edges{1});

    w_astdp_hist_map(mu_pre,:,sd_pre) = w_astdp_count(1:end)/n_pre;
    w_mstdp_hist_map(mu_pre,:,sd_pre) = w_mstdp_count(1:end)/n_pre;

    w_astdc_hist_map(mu_pre,:,sd_pre) = w_astdc_count(1:end)/n_pre;
    w_mstdc_hist_map(mu_pre,:,sd_pre) = w_mstdc_count(1:end)/n_pre;

  end
end

%% display results
% clc;
% close all;

subplot_titles1 = [{['\sigma=' num2str(sd_Dt_pre(1)) 'ms']}; ...
  {['\sigma=' num2str(sd_Dt_pre(2)) 'ms']}; ...
  {['\sigma=' num2str(sd_Dt_pre(3)) 'ms']}];
  %['A' 'B' 'C'];
subplot_titles2 = [{['\sigma=' num2str(sd_Dt_pre(1)) 'ms']}; ...
  {['\sigma=' num2str(sd_Dt_pre(2)) 'ms']}; ...
  {['\sigma=' num2str(sd_Dt_pre(3)) 'ms']}];
  %['D' 'E' 'F'];
  
ax_pos_col = [0.12, 0.99, 0.39, 0.25; ...
          0.56, 0.99, 0.39, 0.25];
fig_w = 12;
fig_h = 12;

yl_h = zeros(sd_n,1);

% additive STDP
fig_gaussian_w_hist_im_astdp = figure;
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

for sd_pre = 1:sd_n
  
  subplot(sd_n, 2, (sd_pre*2)-1);
  imagesc([mu_Dt_pre(1),mu_Dt_pre(end)], [1/100,1-1/100], ...
    w_astdp_hist_map(:,:,sd_pre)', [0,1]);
  axis xy;
  set(gca, FS, fs_axis, FN, f_name);
  set(gca, 'XTick', mu_Dt_pre(1:(mu_n-1)/4:end));
  set(gca, 'YTick', [0,0.25,0.5,0.75,1]);
  set(gca, 'Position', ax_pos_col(1,:) + [0,-0.295*sd_pre,0,0]);
  
  ylim([-0.05, 1.05]);
  
  if sd_pre == 1
    title('addSTDP', 'FontWeight', 'Normal', FS, fs_label);
  end
  if sd_pre ~= sd_n
    set(gca, 'XTickLabel', {});
    yl_h(sd_pre) = ylabel('w_{i,j}[M]', FS, fs_label, FN, f_name);
  else
    xlabel('\mu, mean \Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);
    yl_h(sd_pre) = ylabel('w_{i,j}[M]', FS, fs_label, FN, f_name);
  end
  set(yl_h(sd_pre),'Unit','Normalized');
  set(yl_h(sd_pre),'Position',get(yl_h(sd_pre),'Position')+[0.03,0,0]);
  
  colormap(cmap_inv_grey); 

end

for sd_pre = 1:sd_n
  
  subplot(sd_n, 2, sd_pre*2);
  imagesc([mu_Dt_pre(1),mu_Dt_pre(end)], [1/100 1-1/100], ...
    w_astdc_hist_map(:,:,sd_pre)', [0,1]);
  axis xy;
  set(gca, 'YAxisLocation', 'right');
  set(gca, FS, fs_axis, FN, f_name);
  set(gca, 'XTick', mu_Dt_pre(1:(mu_n-1)/4:end));
  set(gca, 'YTick', [0,0.25,0.5,0.75,1]);  
  set(gca, 'Position', ax_pos_col(2,:)+[0,-0.295*sd_pre,0,0]);
  
  ylim([-0.05, 1.05]);
  
  if sd_pre == 1
    title('Construction', FW, fw_title, FS, fs_label);
  end
  if sd_pre ~= sd_n
    set(gca, 'XTickLabel', {}, 'YTickLabel', {});
  else
    set(gca, 'YTickLabel', {});
    xlabel('\mu, mean \Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);
  end
  colormap(cmap_inv_grey); 
  ylabel(subplot_titles2(sd_pre), FS, fs_label, FN, f_name);
  
end

%ti = get(gca,'TightInset');
%set(gca,'Position',[ti(1) ti(2) 1-ti(3)-ti(1) 1-ti(4)-ti(2)]);

%set(gca,'units','centimeters')
%pos = get(gcf,'Position');
%ti = get(gca,'TightInset');

if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_gaussian_w_hist_im_astdp = ...
    ['fig_gaussian_w_hist_im_astdp' date_tag];

  saveas(fig_gaussian_w_hist_im_astdp, ...
    [fn_gaussian_w_hist_im_astdp FT_FIG]);
  disp(['Image saved as "' fn_gaussian_w_hist_im_astdp FT_FIG '"']);
  
  saveas(fig_gaussian_w_hist_im_astdp, ...
    [fn_gaussian_w_hist_im_astdp FT_PDF]);
  disp(['Image saved as "' fn_gaussian_w_hist_im_astdp FT_PDF '"']);
  
%   FT_PDF = '-dpdf';
%   print(fig_gaussian_w_hist_im_astdp, ...
%     fn_gaussian_w_hist_im_astdp, FT_PDF);
%   disp(['Image saved as "' fn_gaussian_w_hist_im_astdp '.pdf"']);
end

%% save example histogram
% additive STDP
% clc;
% close all;

ax_pos_col_hist_ex = [0.12, 0.25, 0.39, 0.65; ...
          0.56, 0.25, 0.39, 0.65];

mu_example = -7;
mu_example_ind = find(mu_Dt_pre==mu_example);
sd_example = 5;
sd_example_ind = find(sd_Dt_pre==sd_example);

fig_w = 12;
fig_h = 5;

fig_gaussian_w_hist_ex_astdp = figure;
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

subplot(1,2,1);
imagesc([mu_Dt_pre(1),mu_Dt_pre(end)],[1/100,1-1/100],...
      w_astdp_hist_map(:,:,sd_example_ind)',[0,1]);
axis xy;

set(gca, FS, fs_axis, FN, f_name);
set(gca, 'XTick', mu_Dt_pre(1:(mu_n-1)/4:end));
set(gca, 'YTick', [0,0.25,0.5,0.75,1]);

ylim([-0.05, 1.05]);

xlabel('\mu, mean \Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);

title('addSTDP', FW, fw_title);
yl_h = ylabel('w_{i,j}[M]', FS, fs_label, FN, f_name);

set(gca, 'Unit', 'Normalized');
set(gca, 'Position', ax_pos_col_hist_ex(1,:));

set(yl_h,'Unit','Normalized');
set(yl_h,'Position',get(yl_h,'Position')+[0.03,0,0]);

hold on;
plot((mu_example)*[1 1], [-0.1 1.1], 'k', 'LineWidth', 0.2);
colormap(cmap_inv_grey); 


% histogram
FC = 'FaceColor';
f_color = 0.3*[1 1 1];
EC = 'EdgeColor';
e_color = 'none';


subplot(1,2,2);
hist_h = histogram(w_astdp_record(:,mu_example_ind,sd_example_ind),bin_edges{1});

xlim([-0.05 1.05]);
ylim([0 n_pre/5]);

set(gca, FS, fs_axis, FN, f_name);
%set(gca, 'XTick', [0 0.5 1], 'YTick', [0 n_pre/4 n_pre/2 3*n_pre/4 n_pre]);
set(gca, 'XTick', 0:0.25:1, 'YTick', 0:n_pre/20:n_pre/5);
set(gca, 'XTickLabel', {});
set(gca, 'YTickLabel', [{'0'}, {'0.05'} {'0.1'} {'0.15'} {'0.2'} {'0.25'}]);

%xlabel('w_{i,j}[M]', FS, fs_label, FN, f_name);


title('\mu=-7ms, \sigma=5ms', FW, fw_title);
ylabel('Frequency', FS, fs_label, FN, f_name);

set(gca, 'Unit', 'Normalized');
set(gca, 'Position', ax_pos_col_hist_ex(2,:));

%h = findobj(gca,'Type','patch');
set(hist_h,FC,f_color,EC,e_color);

view(90,-90);

if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_gaussian_w_hist_ex_astdp = ...
    ['fig_gaussian_w_hist_ex_astdp' date_tag];

  saveas(fig_gaussian_w_hist_ex_astdp, ...
    [fn_gaussian_w_hist_ex_astdp FT_FIG]);
  disp(['Image saved as "' fn_gaussian_w_hist_ex_astdp FT_FIG '"']);

  saveas(fig_gaussian_w_hist_ex_astdp, ...
    [fn_gaussian_w_hist_ex_astdp FT_PDF]);
  disp(['Image saved as "' fn_gaussian_w_hist_ex_astdp FT_PDF '"']);
  
end


%% multiplicative STDP histogram images
ax_pos_col = [0.12, 0.99, 0.39, 0.25; ...
          0.56, 0.99, 0.39, 0.25];
yl_h = zeros(sd_n,1);

fig_w = 12;
fig_h = 12;

fig_gaussian_w_hist_im_mstdp = figure;
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

for sd_pre = 1:sd_n
    
  subplot(sd_n,2,(sd_pre*2)-1);
  imagesc([mu_Dt_pre(1),mu_Dt_pre(end)],[1/100,1-1/100],...
    w_mstdp_hist_map(:,:,sd_pre)',[0,1]);
  axis xy;
  set(gca, FS, fs_axis, FN, f_name);
  set(gca, 'XTick', mu_Dt_pre(1:(mu_n-1)/4:end));
  set(gca, 'YTick', [0,0.25,0.5,0.75,1]);
  set(gca, 'Position', ax_pos_col(1,:) + [0,-0.295*sd_pre,0,0]);
  
  ylim([-0.05, 1.05]);
  
  if sd_pre == 1
    title('mSTDP', 'FontWeight', 'Normal', FS, fs_label);
  end
  if sd_pre ~= sd_n
    set(gca, 'XTickLabel', {});
  else
    xlabel('\mu, mean \Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);
  end
  
  yl_h(sd_pre) = ylabel('w_{i,j}[M]', FS, fs_label, FN, f_name);
  set(yl_h(sd_pre),'Unit','Normalized');
  set(yl_h(sd_pre),'Position',get(yl_h(sd_pre),'Position')+[0.03,0,0]);   
  
  colormap(cmap_inv_grey); 

end

for sd_pre = 1:sd_n
  
  subplot(sd_n,2,sd_pre*2);
  imagesc([mu_Dt_pre(1) mu_Dt_pre(end)],[0 1],...
    w_mstdc_hist_map(:,:,sd_pre)',[0 1]);
  axis xy;
  set(gca, 'YAxisLocation', 'right');
  set(gca, FS, fs_axis, FN, f_name);
  set(gca, 'XTick', mu_Dt_pre(1:(mu_n-1)/4:end));
  set(gca, 'YTick', [0,0.25,0.5,0.75,1]);  
  set(gca, 'Position', ax_pos_col(2,:)+[0,-0.295*sd_pre,0,0]);
  
  ylim([-0.05, 1.05]);
  
  set(gca, 'YTickLabel', {});
  if sd_pre == 1
    title('Construction', FW, fw_title, FS, fs_label);
  end
  if sd_pre ~= sd_n
    set(gca, 'XTickLabel', {}); 
  else
    xlabel('\mu, mean \Delta{}t_{i,j} [ms]', FS, fs_label, FN, f_name);
  end
  
  colormap(cmap_inv_grey); 
  ylabel(subplot_titles2(sd_pre), FS, fs_label, FN, f_name);

end


if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_gaussian_w_hist_im_mstdp = ...
    ['fig_gaussian_w_hist_im_mstdp' date_tag];

  saveas(fig_gaussian_w_hist_im_mstdp, ...
    [fn_gaussian_w_hist_im_mstdp FT_FIG]);
  disp(['Image saved as "' fn_gaussian_w_hist_im_mstdp FT_FIG '"']);

  saveas(fig_gaussian_w_hist_im_mstdp, ...
    [fn_gaussian_w_hist_im_mstdp FT_PDF]);
  disp(['Image saved as "' fn_gaussian_w_hist_im_mstdp FT_PDF '"']);

end

%% plot mean synapse weights
w_astdp_mean = permute(mean(w_astdp_record),[2,3,1]);
w_astdp_est_mean = permute(mean(w_astdp_est_record),[2,3,1]);

w_mstdp_mean = permute(mean(w_mstdp_record),[2,3,1]);
w_mstdp_est_mean = permute(mean(w_mstdp_est_record),[2,3,1]);

lc_grey = [0.1 * [1,1,1]; 0.5 * [1,1,1]; 0.7 * [1,1,1]];

fig_w = 12;
fig_h =  8;

fig_mean_weight_astdp = figure(5);
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

subplot(2,1,1);
for k = 1:3
    line(mu_Dt_pre', w_astdp_mean(:,k), 'Color', lc_grey(k,:), ...
        'LineStyle', 'none', 'Marker', 'd', 'MarkerSize', 3);
    line(mu_Dt_pre', w_astdp_est_mean(:,k), 'Color', lc_grey(k,:), ...
        'LineStyle', 'none', 'Marker', '+', 'MarkerSize', 5);
end
set(gca, 'YTick', 0:0.25:1);
set(gca, 'XTickLabels', {});
box on;

ylabel('Mean w[M]')
leg_h = legend('addSTDP', 'Construction');

ylim([-0.05, 1.05]);
xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);

set(gca,'Unit','Normalized');
set(gca,'Position',get(gca,'Position')+[0.0,0.01,0.05,0.05]);
set(leg_h,'Unit','Normalized');
set(leg_h,'Position',get(leg_h,'Position')+[0.015,0.02,0.0,0.0]);

%plot error
subplot(2,1,2);
for k = 1:3
    line(mu_Dt_pre', w_astdp_est_mean(:,k)-w_astdp_mean(:,k), ...
        'Color', lc_grey(k,:), 'Marker', '+');
end
set(gca, 'YTick', -0.04:0.02:0.06);
box on;

xl_h = xlabel('\mu, mean \Delta{}t_{i,j} [ms]');
yl_h = ylabel('Difference');
leg_h = legend('\sigma{}=1ms', '\sigma{}=2ms', '\sigma{}=5ms');

ylim([-0.044, 0.064]);
xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);

set(gca,'Unit','Normalized');
set(gca,'Position',get(gca,'Position')+[0.0,0.04,0.05,0.05]);
set(xl_h,'Unit','Normalized');
set(xl_h,'Position',get(xl_h,'Position')+[0.0,0.045,0.0]);
set(yl_h,'Unit','Normalized');
set(yl_h,'Position',get(yl_h,'Position')+[0.0,0.0,0.0]);
set(leg_h,'Unit','Normalized');
set(leg_h,'Position',get(leg_h,'Position')+[0.015,0.02,0.0,0.0]);

%% save mean weights figure for mstdp
if save_mean_weights_figs
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_mean_w_astdp = ['fig_gaussian_mean_w_astdp' date_tag];

  saveas(fig_mean_weight_astdp, [fn_mean_w_astdp FT_FIG]);
  disp(['Image saved as "' fn_mean_w_astdp FT_FIG '"']);

  saveas(fig_mean_weight_astdp, [fn_mean_w_astdp FT_PDF]);
  disp(['Image saved as "' fn_mean_w_astdp FT_PDF '"']);
end

%% Mean weight - multiplicative STDP
fig_mean_weight_mstdp = figure(6);
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');


subplot(2,1,1);
for k = 1:3
    line(mu_Dt_pre', w_mstdp_mean(:,k), 'Color', lc_grey(k,:), ...
        'LineStyle', 'none', 'Marker', 'd', 'MarkerSize', 3);
    line(mu_Dt_pre', w_mstdp_est_mean(:,k), 'Color', lc_grey(k,:), ...
        'LineStyle', 'none', 'Marker', '+', 'MarkerSize', 5);
end
set(gca, 'YTick', 0.2:0.1:0.8);
set(gca, 'XTickLabels', {});
box on;

ylabel('Mean w[M]')
leg_h = legend('mSTDP', 'Construction');

ylim([0.15, 0.85]);
xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);

set(gca,'Unit','Normalized');
set(gca,'Position',get(gca,'Position')+[0.0,0.01,0.05,0.05]);
set(leg_h,'Unit','Normalized');
set(leg_h,'Position',get(leg_h,'Position')+[0.015,0.02,0.0,0.0]);

%plot error
subplot(2,1,2);
for k = 1:3
    line(mu_Dt_pre', (w_mstdp_est_mean(:,k)-w_mstdp_mean(:,k))*1e3, ...
        'Color', lc_grey(k,:), 'Marker', '+');
end
set(gca, 'YTick', -2:1:3);
box on;

xl_h = xlabel('\mu, mean \Delta{}t_{i,j} [ms]');
yl_h = ylabel('Difference (\times{}10^{-3})');
leg_h = legend('\sigma{}=1ms', '\sigma{}=2ms', '\sigma{}=5ms',...
    'Location', 'NorthWest');

ylim([-2.2, 3.2]);
xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);

set(gca,'Unit','Normalized');
set(gca,'Position',get(gca,'Position')+[0.0,0.04,0.05,0.05]);
set(xl_h,'Unit','Normalized');
set(xl_h,'Position',get(xl_h,'Position')+[0.0,0.045,0.0]);
set(yl_h,'Unit','Normalized');
set(yl_h,'Position',get(yl_h,'Position')+[0.0,0.0,0.0]);
set(leg_h,'Unit','Normalized');
set(leg_h,'Position',get(leg_h,'Position')+[-0.015,0.02,0.0,0.0]);

%% save mean weights figure for mstdp
if save_mean_weights_figs
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_mean_w_mstdp = ['fig_gaussian_mean_w_mstdp' date_tag];

  saveas(fig_mean_weight_mstdp, [fn_mean_w_mstdp FT_FIG]);
  disp(['Image saved as "' fn_mean_w_mstdp FT_FIG '"']);

  saveas(fig_mean_weight_mstdp, [fn_mean_w_mstdp FT_PDF]);
  disp(['Image saved as "' fn_mean_w_mstdp FT_PDF '"']);
end
