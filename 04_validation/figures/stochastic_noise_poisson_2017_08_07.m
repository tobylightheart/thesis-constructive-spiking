% spike-timing noise simulation (Gaussian)
%  additive STDP (addSTDP)
%  multiplicative STDP (mSTDP)
%  addSTDP constructive approximation
%  mSTDP constructive approximation

clearvars;
close all;
clc;

save_figures = true;

load('rng_state.mat');
rng(rng_state);

date_tag = datestr(now,'_yyyymmdd_HHMMSS');
e_small = 1e-6;

%% simulation parameters
n_pre = 1e6;   % number of presynaptic neurons

n_post_astdp = 1; % number of postsynaptic neurons with addSTDP
n_post_mstdp = 1; % number of postsynaptic neurons with mSTDP

n_post_c = 0; % initial number of postsynaptic neurons constructed

w_max = 1;    % maximum synapse weight
w_min = 0;    % minimum synapse weight
w_mu = (w_max-w_min)/2; % initial weight mean
w_0 = w_mu*ones(n_pre,1);

w_astdp = w_0;
w_mstdp = w_0;

% STDP parameters (additive and multiplicative)
A_p = 0.015;
A_n = 0.015;
STDP_tau = 20;

% Spike-Timing-Dependent Construction parameters
T_p = 2.5*STDP_tau;
T_n = 2.5*STDP_tau;

%% neuron activity
rate = [0.005, 0.01, 0.02, 0.1]; %[0.001 0.002 0.005 0.01];
n_rate = length(rate);

%iter = 50;   % number of events assumed for construction
iter = 40;   % number of events (40 plasticity) 

w_astdp_record = zeros(n_pre,n_rate);
w_mstdp_record = zeros(n_pre,n_rate);

w_astdp_est_record = zeros(n_pre,n_rate);
w_mstdp_est_record = zeros(n_pre,n_rate);
w_mstdp_est_apx_record = zeros(n_pre,n_rate);

%% plot an example Poisson spike times

% change display parameters
FS = 'FontSize';
f_size = 10;
FN = 'FontName';
f_name = 'Arial';
FW = 'FontWeight';
f_weight = 'Normal';

FC = 'FaceColor';
f_color = 0.3*[1 1 1];
EC = 'EdgeColor';
e_color = 'none';

ex_min = -20.4;
ex_max = 20.4;
n_ex = 20;
r = 3;

Dt_pre = [  log(rand(n_pre,1))/(2*rate(r)), ...
            -log(rand(n_pre,1))/(2*rate(r))];

fig_w = 12; %10;
fig_h = 6; %8;    

fig_poisson_spikes = figure;
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

hold on;
for n = 1:n_ex
  plot([ex_min ex_max], [n n], 'k');
  plot(Dt_pre(n,1)*[1 1], [n n+0.5], 'k');
  plot(Dt_pre(n,2)*[1 1], [n n+0.5], 'k');
  
end

ylim([-1 n_ex+2]);
xlim([ex_min ex_max]);

set(gca, FS, f_size, FN, f_name);
set(gca, 'YTick', [], 'XTick', -20:5:20, 'Box', 'Off', 'YColor', 'w');

xlabel('\Delta{}t_{i,j} [ms]'); %, FS, f_size, FN, f_name);
ylabel('Presynaptic Neurons', 'Color', 'k'); %, FS, f_size, FN, f_name);

set(gca,'Position',get(gca,'Position') + [-0.05,0.02,0.1,0.05]);

%grid on;

if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_poisson_w_hist_astdp = ['fig_poisson_spikes' date_tag];

  saveas(fig_poisson_spikes, [fn_poisson_w_hist_astdp FT_FIG]);
  disp(['Image saved as "' fn_poisson_w_hist_astdp FT_FIG '"']);

  saveas(fig_poisson_spikes, [fn_poisson_w_hist_astdp FT_PDF]);
  disp(['Image saved as "' fn_poisson_w_hist_astdp FT_PDF '"']);
end
  
%% Iterate through spike rates
% simulate plasticity
% simulate construction

for r = 1:n_rate

  for m = 1:iter
    % Neuron Activity
    Dt_pre = [  log(rand(n_pre,1))/(2*rate(r)), ...
                -log(rand(n_pre,1))/(2*rate(r))];
    
    w_astdp = min(w_max, w_astdp + A_p*exp(Dt_pre(:,1)/STDP_tau));
    w_astdp = max(w_min, w_astdp - A_n*exp(-Dt_pre(:,2)/STDP_tau));  

    w_mstdp = w_mstdp ...
      + (w_max-w_mstdp).*A_p.*exp(Dt_pre(:,1)/STDP_tau);    
    w_mstdp = w_mstdp ...
      + (w_min-w_mstdp).*A_n.*exp(-Dt_pre(:,2)/STDP_tau);
    
    w_astdp_record(:,r) = w_astdp;
    w_mstdp_record(:,r) = w_mstdp;     
    
  end

  
  Dt_pre = [  log(rand(n_pre,1))/(2*rate(r)), ...
              -log(rand(n_pre,1))/(2*rate(r))];
  
  Dw_p = A_p*exp(Dt_pre(:,1)/STDP_tau);
  Dw_n = A_n*exp(-Dt_pre(:,2)/STDP_tau);
  
  w_astdp_est_record(:,r) = min(w_max - Dw_n, ...
              max(w_min, w_0 + iter*(Dw_p - Dw_n)));
  
  % compute the expected weight for mSTDP synapses  
  % exact iteration
  w_mstdp_AST = (w_max*Dw_p.*(1-Dw_n) + w_min*Dw_n)...
              ./(1 - (1-Dw_p).*(1-Dw_n));
  % if Dw_p ~ 0 and Dw_n ~ 0, AST = NaN, but should equal (w_max+w_min)/2
  w_mstdp_AST(Dw_p<e_small & Dw_n<e_small) = (w_max+w_min)/2;
  
  w_mstdp_est_record(:,r) = w_mstdp_AST + ...
              (w_0 - w_mstdp_AST).*((1-Dw_p).^iter).*((1-Dw_n).^iter);
            
end %rate for-loop

% display results
% clc;
% close all;

%% Additive STDP

bin_step = 0.02;
bin_edges = -0.01 : bin_step : 1.01;
%bin_edges(1) = bin_edges(1) - bin_step;
%bin_edges(end) = bin_edges(end) + bin_step;

n_bins = size(bin_edges,2);

ax_pos_col = [0.115, 0.985, 0.40, 0.19; ...
          0.55, 0.985, 0.40, 0.19];
ax_shift_r = -0.225;

subplot_titles1 = [{['\lambda=' num2str(rate(1)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(2)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(3)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(4)*1000) 'Hz']}];
subplot_titles2 = [{['\lambda=' num2str(rate(1)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(2)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(3)*1000) 'Hz']}; ...
  {['\lambda=' num2str(rate(4)*1000) 'Hz']}];

x_ticks = 0:0.25:1; %[0, 0.1:0.2:0.9, 1];
y_ticks_astdp = 0:n_pre/20:n_pre/4;
y_tick_labels_astdp = [{'0'} {'0.05'} {'0.10'} {'0.15'} {'0.20'} {'0.25'}];


fig_w = 12;
fig_h = 14;

% additive STDP
fig_poisson_w_hist_astdp = figure(2);
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

h_hist_astdp = gobjects(n_rate,2);

for r = 1:n_rate
  
  subplot(n_rate,2,(r*2)-1);
  h_hist_astdp(r,1) = histogram(w_astdp_record(:,r), bin_edges);
  xlim([0-bin_step/2 1+bin_step/2]);
  ylim([y_ticks_astdp(1) y_ticks_astdp(end)]);
  %grid on;
  
  set(gca, FS, f_size, FN, f_name);
  set(gca, 'XTick', x_ticks, 'YTick', y_ticks_astdp);
  set(gca, 'YTickLabel', y_tick_labels_astdp);
  set(gca, 'Position', ax_pos_col(1,:)+[0,ax_shift_r*r,0,0]);
  
  %h = findobj(gca,'Type','patch');
  %set(h,FC,f_color,EC,e_color);
  set(h_hist_astdp(r,1),FC,f_color,EC,e_color);
  
  if r == 1
    title('addSTDP', FW, f_weight);
  end
  if r ~= n_rate
    set(gca, 'XTickLabel', {});
  else
    xlabel('w[M]'); %, FS, f_size, FN, f_name);
    %ylabel('Distribution', FS, f_size, FN, f_name);
  end
  ylabel('Frequency'); %, FS, f_size, FN, f_name);

end

for r = 1:n_rate
  
  subplot(n_rate,2,r*2);
  h_hist_astdp(r,2) = histogram(w_astdp_est_record(:,r), bin_edges);
  xlim([0-bin_step/2 1+bin_step/2]);
  ylim([y_ticks_astdp(1) y_ticks_astdp(end)]);
  
  set(gca, FS, f_size, FN, f_name);
  set(gca, 'XTick', x_ticks, 'YTick', y_ticks_astdp);
  set(gca, 'YAxisLocation', 'right', 'YTickLabel', {});
  set(gca, 'Position', ax_pos_col(2,:)+[0,ax_shift_r*r,0,0]);
  ylabel(subplot_titles2(r));
  
%   h = findobj(gca,'Type','patch');
%   set(h,FC,f_color,EC,e_color);
  set(h_hist_astdp(r,2),FC,f_color,EC,e_color);
  
  if r == 1
    title('Construction', FW, f_weight);
  end
  if r ~= n_rate
    set(gca, 'XTickLabel', {});
   else
     xlabel('w[M]'); %, FS, f_size, FN, f_name);
  end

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
  fn_poisson_w_hist_astdp = ['fig_poisson_w_hist_astdp' date_tag];

  saveas(fig_poisson_w_hist_astdp, [fn_poisson_w_hist_astdp FT_FIG]);
  disp(['Image saved as "' fn_poisson_w_hist_astdp FT_FIG '"']);

  saveas(fig_poisson_w_hist_astdp, [fn_poisson_w_hist_astdp FT_PDF]);
  disp(['Image saved as "' fn_poisson_w_hist_astdp FT_PDF '"']);
end

%% Multiplicative STDP

y_ticks_mstdp = [0, (0.1:0.2:0.7)*n_pre];
y_tick_labels_mstdp = [{'0'} {'0.1'} {'0.3'} {'0.5'} {'0.7'}];

fig_w = 12;
fig_h = 14;

fig_poisson_w_hist_mstdp = figure(3);
set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

h_hist_mstdp = gobjects(n_rate,2);

for r = 1:n_rate
  
  subplot(n_rate,2,(r*2)-1);
  h_hist_mstdp(r,1) = histogram(w_mstdp_record(:,r), bin_edges);
  xlim([0-bin_step/2 1+bin_step/2]);
  ylim([y_ticks_mstdp(1) y_ticks_mstdp(end)]);
  
  set(gca, FS, f_size, FN, f_name);
  set(gca, 'XTick', x_ticks, 'YTick', y_ticks_mstdp);
  set(gca, 'YTickLabel', y_tick_labels_mstdp);
  %set(gca, 'Position', [0.12, 0.96-0.21*r, 0.36, 0.17]); % without ylabel
  set(gca, 'Position', ax_pos_col(1,:)+[0,ax_shift_r*r,0,0]);
  
%   h = findobj(gca,'Type','patch');
%   set(h,FC,f_color,EC,e_color);
  set(h_hist_mstdp(r,1),FC,f_color,EC,e_color);
  
  if r == 1
    title('mSTDP',FW,f_weight);
  end
  if r ~= n_rate
    set(gca, 'XTickLabel', {});
  else
    xlabel('w[M]'); %, FS, f_size, FN, f_name);
    % ylabel('Distribution', FS, f_size, FN, f_name);
  end
  ylabel('Frequency'); %, FS, f_size, FN, f_name);
  
end

for r = 1:n_rate
  
  subplot(n_rate,2,r*2);
  h_hist_mstdp(r,2) = histogram(w_mstdp_est_record(:,r), bin_edges);
  xlim([0-bin_step/2 1+bin_step/2]);
  ylim([y_ticks_mstdp(1) y_ticks_mstdp(end)]);
  
  set(gca, FS, f_size, FN, f_name);
  set(gca, 'XTick', x_ticks, 'YTick', y_ticks_mstdp);
  set(gca, 'YAxisLocation', 'right', 'YTickLabel', {});
  %set(gca, 'Position', [0.52, 0.96-0.21*r, 0.36, 0.17]);
  set(gca, 'Position', ax_pos_col(2,:)+[0,ax_shift_r*r,0,0]);
  ylabel(subplot_titles2(r));
  
%   h = findobj(gca,'Type','patch');
%   set(h,FC,f_color,EC,e_color);
  set(h_hist_mstdp(r,2),FC,f_color,EC,e_color);
  
  if r == 1
    title('Construction',FW,f_weight);
  end
  if r ~= n_rate
    set(gca, 'XTickLabel', {});
   else
     xlabel('w[M]'); %, FS, f_size, FN, f_name);
  end

end


if save_figures
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  fn_poisson_w_hist_mstdp = ['fig_poisson_w_hist_mstdp' date_tag];

  saveas(fig_poisson_w_hist_mstdp, [fn_poisson_w_hist_mstdp FT_FIG]);
  disp(['Image saved as "' fn_poisson_w_hist_mstdp FT_FIG '"']);

  saveas(fig_poisson_w_hist_mstdp, [fn_poisson_w_hist_mstdp FT_PDF]);
  disp(['Image saved as "' fn_poisson_w_hist_mstdp FT_PDF '"']);
end

%% Increasing iterations weight changes
% clc;
% cmap_inv_grey = [1:-1/127:0; 1:-1/127:0; 1:-1/127:0;]'; 
% 
% 
% % The last bin is only the last bin edge value
% bin_step = 0.05;
% bin_weight_edges = 0 : bin_step : 1;
% bin_weight_edges(1) = bin_weight_edges(1) - bin_step;
% bin_weight_edges(end) = bin_weight_edges(end) + bin_step;
% 
% n_bins = size(bin_weight_edges,2)-1;
% 
% w_astdp_hist_map = zeros(iter+1, n_bins, n_rate);
% w_mstdp_hist_map = zeros(iter+1, n_bins, n_rate);
% 
% w_astdc_hist_map = zeros(iter+1, n_bins, n_rate);
% w_mstdc_hist_map = zeros(iter+1, n_bins, n_rate);
% 
% for r = 1:n_rate
% for M = 1:(iter+1)
% 
% w_astdp_count = histc(record_w_astdp(:,M+(r-1)*iter),bin_weight_edges);
% w_mstdp_count = histc(w_mstdp_record(:,M+(r-1)*iter),bin_weight_edges);
% 
% w_astdc_count = histc(w_astdp_est_record(:,M+(r-1)*iter),bin_weight_edges);
% w_mstdc_count = histc(w_mstdp_est_record(:,M+(r-1)*iter),bin_weight_edges);
% 
% w_astdp_hist_map(M,:,r) = w_astdp_count(1:(end-1))/n_pre;
% w_mstdp_hist_map(M,:,r) = w_mstdp_count(1:(end-1))/n_pre;
% 
% w_astdc_hist_map(M,:,r) = w_astdc_count(1:(end-1))/n_pre;
% w_mstdc_hist_map(M,:,r) = w_mstdc_count(1:(end-1))/n_pre;
% 
% end
% end
% 
% 
% % additive STDP
% figure;
% for r = 1:n_rate
%   
%   subplot(n_rate,2,(r*2)-1);
%   imagesc([0 iter],[0 1],...
%     w_astdp_hist_map(:,:,r)',[0 1]);
%   axis xy;
%   set(gca, FS, f_size, FN, f_name);
%   set(gca, 'XTick', 0:iter/2:iter);
%   set(gca, 'Position', [0.16, 0.96-0.21*r, 0.35, 0.17]);
%   
%   if r == 1
%     title('addSTDP');
%   end
%   if r ~= n_rate
%     set(gca, 'XTickLabel', {});
%     ylabel('Weight', FS, f_size, FN, f_name);
%   else
%     xlabel('Iterations, M', FS, f_size, FN, f_name);
%     ylabel('Weight', FS, f_size, FN, f_name);
%   end
%   colormap(cmap_inv_grey); 
% 
% end
% 
% for r = 1:n_rate
%   
%   subplot(n_rate,2,r*2);
%   imagesc([0 iter],[0 1],...
%     w_astdc_hist_map(:,:,r)',[0 1]);
%   axis xy;
%   set(gca, 'YAxisLocation', 'right');
%   set(gca, FS, f_size, FN, f_name);
%   set(gca, 'XTick', [0:iter/2:iter]);
%   set(gca, 'Position', [0.56, 0.96-0.21*r, 0.35, 0.17]);  
%   
%   if r == 1
%     title('Estimate');
%   end
%   if r ~= n_rate
%     set(gca, 'XTickLabel', {}, 'YTickLabel', {});
%   else
%     set(gca, 'YTickLabel', {});
%     xlabel('Iterations, M', FS, f_size, FN, f_name);
%   end
%   colormap(cmap_inv_grey); 
%   ylabel(subplot_titles2(r));
%   
% end

