%% Idealised Neural Triplet Simulation (simple)
%  additive STDP (addSTDP)
%  multiplicative STDP (mSTDP)
%  addSTDP constructive approximation
%  mSTDP constructive approximation

clearvars;
close all;
clc;

save_figures = false;

date_tag = datestr(now,'_yyyymmdd_HHMMSS');

%% parameters
Dt_pre = [-50:2:-2; 50:-2:2];
n_pre_size = length(Dt_pre)*[1 1];  % number of presynaptic neurons

% relative spike-times of presynaptic neurons
Dt_pre_mat = zeros(n_pre_size(1), n_pre_size(2), 2);
Dt_pre_mat(:,:,1) = bsxfun(@times, ...
  Dt_pre(1,:), ones(n_pre_size(1),n_pre_size(2))); 
Dt_pre_mat(:,:,2) = bsxfun(@times, ...
  Dt_pre(2,:)', ones(n_pre_size(1),n_pre_size(2))); 

n_post_astdp = 1; % number of postsynaptic neurons with addSTDP
n_post_mstdp = 1; % number of postsynaptic neurons with mSTDP

n_post_c = 0; % initial number of postsynaptic neurons constructed

w_max = 1;    % maximum synapse weight
w_min = 0;    % minimum synapse weight
w_mu = (w_max-w_min)/2; % initial weight mean
w_0 = w_mu*ones(n_pre_size(1),n_pre_size(2));

w_astdp = w_0; % initial weight
w_mstdp = w_0;

% STDP parameters (additive and multiplicative)
A_p = 0.015;     % STDP curve positive amplitude
A_n = 0.015;     % STDP curve negative amplitude
STDP_tau = 20;  % STDP curve time constant (tau_p = tau_n)

% Spike-Timing-Dependent Construction parameters
T_p = 2.5*STDP_tau;
T_n = 2.5*STDP_tau;

%% neuron activity
iter = 50;

%% numerical evaluation
w_astdp_record = zeros(n_pre_size(1), n_pre_size(2), iter+1);
w_mstdp_record = zeros(n_pre_size(1), n_pre_size(2), iter+1);
w_astdp_est_record = zeros(n_pre_size(1), n_pre_size(2), iter+1);
w_mstdp_est_record = zeros(n_pre_size(1), n_pre_size(2), iter+1);
w_mstdp_est_apx_record = zeros(n_pre_size(1), n_pre_size(2), iter+1);

w_astdp_record(:,:,1) = w_0;
w_mstdp_record(:,:,1) = w_0;
w_astdp_est_record(:,:,1) = w_0;
w_mstdp_est_record(:,:,1) = w_0;
w_mstdp_est_apx_record(:,:,1) = w_0;

for m = 1:iter
  
  Dw_p = A_p*exp(Dt_pre_mat(:,:,1)/STDP_tau);
  Dw_n = A_n*exp(-Dt_pre_mat(:,:,2)/STDP_tau);
  
  w_astdp = min(w_max, w_astdp + Dw_p);
  w_astdp = max(w_min, w_astdp - Dw_n); 
  
  w_mstdp = w_mstdp ...
    + (w_max-w_mstdp).*Dw_p;    
  w_mstdp = w_mstdp ...
    + (w_min-w_mstdp).*Dw_n;
  
  w_astdp_record(:,:,m+1) = w_astdp;
  w_mstdp_record(:,:,m+1) = w_mstdp;    
  
  n_post_c = n_post_c + 1;
  
  % compute the expected weight for aSTDP synapses
  w_astdp_est = min(w_max - Dw_n, max(w_min, w_0 + m*(Dw_p - Dw_n)));
  w_astdp_est_record(:,:,n_post_c+1) = w_astdp_est;  

  % compute the expected weight for mSTDP synapses  
  % exact iteration
  w_mstdp_AST = (w_max*Dw_p.*(1-Dw_n) + w_min*Dw_n)...
              ./(1 - (1-Dw_p).*(1-Dw_n));
  w_mstdp_est = w_mstdp_AST + ...
              (w_0 - w_mstdp_AST).*((1-Dw_p).^m).*((1-Dw_n).^m);
  
  w_mstdp_est_record(:,:,n_post_c+1) = w_mstdp_est;  
  
  % continuous iteration approximation
  w_mstdp_AST_apx = (w_max*Dw_p + w_min*Dw_n)./(Dw_p + Dw_n);
  w_mstdp_est_apx = w_mstdp_AST_apx ...
    + (w_0 - w_mstdp_AST_apx).*exp(-m*(Dw_p + Dw_n));
  w_mstdp_est_apx_record(:,:,n_post_c+1) = w_mstdp_est_apx;

end


%% set display parameters
FS = 'FontSize';
f_size = 10;
FN = 'FontName';
f_name = 'Arial';
FW = 'FontWeight';
f_weight = 'normal';

FT = '.pdf';

% number of surface plots and box plots
num_surf = 8;
num_box = 0;

%% display results
clc;
close all;

% plot the incoming spike train
fig_ideal_triplets = figure(num_surf+num_box+1);
fig_w = 12;
fig_h = 6;

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0.1, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h+0.1]);
set(gcf, 'PaperPositionMode', 'manual');

hold on;

Dt_min = min(Dt_pre(:));
Dt_max = max(Dt_pre(:));

plot_Dt_ind = [1:20; 20:-1:1];

for n = 1:length(plot_Dt_ind)
  plot([Dt_min-1 Dt_max+1], [n n], 'k');
  plot(Dt_pre(1,plot_Dt_ind(1,n))*[1 1], [n n+0.5], 'k');
  plot(Dt_pre(2,plot_Dt_ind(2,n))*[1 1], [n n+0.5], 'k');
end 

xlim([Dt_min-1 Dt_max+1]);
ylim([-1 length(plot_Dt_ind)+2]);

set(gca, FS, f_size, FN, f_name);
set(gca, 'YTick', [], 'XTick', -50:10:50); %'YColor', 'w');
set(gca, 'YColor', 'w');

xlabel('\Delta{}t_{i,j} [ms]', FS, 11, FN, f_name);
ylabel('Presynaptic Neurons', 'Color', 'k', FS, 11, FN, f_name);

set(gca, FS, f_size, FN, f_name);
set(gca, 'YTick', [], 'XTick', -50:10:50); %, 'Box', 'On'); %'YColor', 'w');
set(gca, 'Position', get(gca,'Position') + [-0.05, 0.02, 0.1, 0.05]);

if save_figures  
  % save figure and print to PDF
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  file_name_ideal_triplets = ['fig_ideal_triplets' date_tag];

  saveas(fig_ideal_triplets, [file_name_ideal_triplets FT_FIG]);
  disp(['Image saved as "' file_name_ideal_triplets FT_FIG '"']);
  
  saveas(fig_ideal_triplets, [file_name_ideal_triplets FT_PDF]);
  disp(['Image saved as "' file_name_ideal_triplets FT_PDF '"']);

%   FT_PDF = '-dpdf';
%   print(fig_ideal_triplets, file_name_ideal_triplets, FT_PDF); %, '-r0');
%   disp(['Image saved as "' file_name_ideal_triplets '.pdf"']);
end

%% display plots for deterministic pre- and postsynaptic spike times
% (plus simulation option 7: postsynpatic LIF neuron model with 
% deterministic presynaptic spike times)
% plot 1: ratio weight change from additive plasticity
% plot 2: ratio weight change from additive construction
% plot 3: ratio weight change from multiplicative plasticity
% plot 4: ratio weight change from (exact) multiplicative construction
% plot 5: ratio weight change from multiplicative construction
% plot 6: difference between additive plasticity and construction
% plot 7: difference between (exact) multiplicative STDP and construction
% plot 8: difference between multiplicative STDP and construction

surf_title(1) = {'Additive STDP'};
surf_title(2) = {'Construction'};
surf_title(3) = {'Multiplicative STDP'};
surf_title(4) = {'Construction'};
surf_title(5) = {'Continuous-m Approximation'};
surf_title(6) = {'Residual Error'};
surf_title(7) = {'Residual Error'};
surf_title(8) = {'Residual Error'};

surf_xlabel(1) = {'\Delta{}t^{(1)}_{i,j} [ms]'};
surf_xlabel(2) = surf_xlabel(1);
surf_xlabel(3) = surf_xlabel(1);
surf_xlabel(4) = surf_xlabel(1);
surf_xlabel(5) = surf_xlabel(1);
surf_xlabel(6) = surf_xlabel(1);
surf_xlabel(7) = surf_xlabel(1);
surf_xlabel(8) = surf_xlabel(1);

surf_ylabel(1) = {'\Delta{}t^{(2)}_{i,j} [ms]'};
surf_ylabel(2) = surf_ylabel(1);
surf_ylabel(3) = surf_ylabel(1);
surf_ylabel(4) = surf_ylabel(1);
surf_ylabel(5) = surf_ylabel(1);
surf_ylabel(6) = surf_ylabel(1);
surf_ylabel(7) = surf_ylabel(1);
surf_ylabel(8) = surf_ylabel(1);

surf_zlabel(1) = {'w_{i,j}[M]'};
surf_zlabel(2) = {'w^{c}_{i,j}[M]'};
surf_zlabel(3) = surf_zlabel(1); %{'w[M]'};
surf_zlabel(4) = surf_zlabel(2);
surf_zlabel(5) = surf_zlabel(2);
surf_zlabel(6) = {'e_{i,j}[M]'};
surf_zlabel(7) = surf_zlabel(6);
surf_zlabel(8) = surf_zlabel(6);

% XTL(1) = {[num2str(pre_delay(1,1)-mu_post_delay)...
%   ',' num2str(pre_delay(2,1)-mu_post_delay)]};
% XTL(2) = {[num2str(pre_delay(1,ceil(n_pre/2))-mu_post_delay)...
%   ',' num2str(pre_delay(2,ceil(n_pre/2))-mu_post_delay)]};
% XTL(3) = {[num2str(pre_delay(1,n_pre)-mu_post_delay)...
%   ',' num2str(pre_delay(2,n_pre)-mu_post_delay)]};

% x-axis: relative presynaptic spike-timing
surf_x(1) = {Dt_pre(1,:)};
surf_x(2) = surf_x(1);
surf_x(3) = surf_x(1);
surf_x(4) = surf_x(1);
surf_x(5) = surf_x(1);
surf_x(6) = surf_x(1);
surf_x(7) = surf_x(1);
surf_x(8) = surf_x(1);

% y-axis: number of STDP iterations
surf_y(1) = {Dt_pre(2,:)};
surf_y(2) = surf_y(1);
surf_y(3) = surf_y(1);
surf_y(4) = surf_y(1);
surf_y(5) = surf_y(1);
surf_y(6) = surf_y(1);
surf_y(7) = surf_y(1);
surf_y(8) = surf_y(1);

% plot 1: ratio weight change from additive plasticity
% plot 2: ratio weight change from additive construction
% plot 3: ratio weight change from multiplicative plasticity
% plot 4: ratio weight change from (exact) multiplicative construction
% plot 5: ratio weight change from multiplicative construction
% plot 6: error between additive plasticity and construction
% plot 7: error between (exact) multiplicative STDP and construction
% plot 8: error between multiplicative STDP and construction
surf_z(1) = {(w_astdp_record(:,:,end))};  % ./ w_0)};
surf_z(2) = {(w_astdp_est_record(:,:,end))};  % ./ w_0)};
surf_z(3) = {(w_mstdp_record(:,:,end))};  % ./ w_0)};
surf_z(4) = {(w_mstdp_est_record(:,:,end))};  % ./ w_0)};
surf_z(5) = {(w_mstdp_est_apx_record(:,:,end))};  % ./ w_0)};
surf_z(6) = {surf_z{2} - surf_z{1}};
surf_z(7) = {surf_z{4} - surf_z{3}};
surf_z(8) = {surf_z{5} - surf_z{3}};

surf_az(1) = {20}; %{10};
surf_az(2) = surf_az(1);
surf_az(3) = surf_az(1);
surf_az(4) = surf_az(1);
surf_az(5) = surf_az(2);
surf_az(6) = {20};  %{-15};
surf_az(7) = {-20}; %surf_az(6);
surf_az(8) = {110};

surf_el(1) = {30}; %{45};
surf_el(2) = surf_el(1);
surf_el(3) = surf_el(1);
surf_el(4) = surf_el(1);
surf_el(5) = surf_el(2);
surf_el(6) = {40};
surf_el(7) = {25}; %surf_el(6);
surf_el(8) = {30}; 

fig_surf_h = zeros(num_surf,1);

ax_surf_h = zeros(num_surf,1);
xl_h = zeros(num_surf,1);
yl_h = zeros(num_surf,1);
zl_h = zeros(num_surf,1);


%% additive STDP and constructed estimates
fig_surf_h(1) = figure(1);
fig_w = 14; 
fig_h = 8; 

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

for f = 1:2
  ax_surf_h(f) = subplot(1,2,f);
  surf(surf_x{f}, surf_y{f}, surf_z{f});

  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
  yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
  %zlabel(surf_zlabel{f}, 'Interpreter', 'latex', FS, f_size, FN, f_name);
  zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);

  set(gca, FS, f_size, FN, f_name);
  set(gca, 'ZTick', 0:0.2:1);
  set(gca, 'YTick', Dt_pre(2,[25:-5:5 1]));
  set(gca, 'XTick', Dt_pre(1,[1 5:5:25]));

  zlim([0 1]);  
  xlim([Dt_min, -2]);
  ylim([2 Dt_max]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 1
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.00, 0.025, 0.015]);
  else
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.015, 0.00, 0.025, 0.015]);
  end
  set(xl_h(f),'Unit','Normalized');
  set(xl_h(f),'Position',get(xl_h(f),'Position') + [-0.22,0.06,0]);
  set(yl_h(f),'Unit','Normalized');
  set(yl_h(f),'Position',get(yl_h(f),'Position') + [0.135,0.18,0]);
  set(zl_h(f),'Unit','Normalized');
  set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.03,0.25,0]);
end
  
  
%% multiplicative STDP and constructed estimates
fig_surf_h(2) = figure(2);
fig_w = 14; 
fig_h = 8; 

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

for f = 3:4
  ax_surf_h(f) = subplot(1,2,f-2);
  surf(surf_x{f}, surf_y{f}, surf_z{f});

  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
  yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
  %zlabel(surf_zlabel{f}, 'Interpreter', 'latex', FS, f_size, FN, f_name);
  zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);

  set(gca, FS, f_size, FN, f_name);
  set(gca, 'ZTick', 0:0.2:1);
  set(gca, 'YTick', Dt_pre(2,[25:-5:5 1]));
  set(gca, 'XTick', Dt_pre(1,[1 5:5:25]));

  zlim([0 1]);  
  xlim([Dt_min, -2]);
  ylim([2 Dt_max]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 3
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.00, 0.025, 0.015]);
  else
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.015, 0.00, 0.025, 0.015]);
  end
  set(xl_h(f),'Unit','Normalized');
  set(xl_h(f),'Position',get(xl_h(f),'Position') + [-0.22,0.06,0]);
  set(yl_h(f),'Unit','Normalized');
  set(yl_h(f),'Position',get(yl_h(f),'Position') + [0.135,0.18,0]);
  set(zl_h(f),'Unit','Normalized');
  set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.03,0.25,0]);
end
  

%% constructed continuous-m estimates and error
fig_surf_h(3) = figure(3);
fig_w = 14; 
fig_h = 8; 

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

for f = [5,8]
  if f == 5
	ax_surf_h(f) = subplot(1,2,1);
	surf(surf_x{f}, surf_y{f}, surf_z{f});
  elseif f == 8
    ax_surf_h(f) = subplot(1,2,2);
	surf(surf_x{f}, surf_y{f}, surf_z{f}*1e3);
  end

  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  if f == 5
    xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
    yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
    zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);
  elseif f == 8
    xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
    yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name);
    zl_h(f) = zlabel([surf_zlabel{f},' (\times{}10^{-3})'],...
	  FS, f_size, FN, f_name);
  end

  set(gca, FS, f_size, FN, f_name);
  
  set(gca, 'YTick', Dt_pre(2,[25:-5:5 1]));
  set(gca, 'XTick', Dt_pre(1,[1 5:5:25]));

  if f == 5
    set(gca, 'ZTick', 0:0.2:1);
	zlim([0 1]);  
  end
  xlim([Dt_min, -2]);
  ylim([2 Dt_max]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 5
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.00, 0.025, 0.015]);
    set(xl_h(f),'Unit','Normalized');
    set(xl_h(f),'Position',get(xl_h(f),'Position') + [-0.22,0.06,0]);
    set(yl_h(f),'Unit','Normalized');
    set(yl_h(f),'Position',get(yl_h(f),'Position') + [0.135,0.18,0]);
    set(zl_h(f),'Unit','Normalized');
    set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.035,0.25,0]);  
  elseif f == 8
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.005, 0.00, 0.025, 0.015]);
    set(xl_h(f),'Unit','Normalized');
    set(xl_h(f),'Position',get(xl_h(f),'Position') + [0.16,0.115,0]);
    set(yl_h(f),'Unit','Normalized');
    set(yl_h(f),'Position',get(yl_h(f),'Position') + [-0.18,0.12,0]);
	set(zl_h(f),'Unit','Normalized');
    set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.035,0.15,0]);
  end

end
  


% 
% for f = 1:num_surf
%   fig_surf_h(f) = figure(f);
%   surf(surf_x{f}, surf_y{f}, surf_z{f});
%   
%   xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
%   ylabel(surf_ylabel{f}, FS, f_size, FN, f_name);
%   zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);
%   set(gca, FS, f_size, FN, f_name);
%   set(gca, 'YTick', Dt_pre(2,[25:-5:5 1]));
%   set(gca, 'XTick', Dt_pre(1,[1 5:5:25]));
% 
%   xlim([Dt_min, -2]);
%   ylim([2 Dt_max]);
%   view(surf_az{f},surf_el{f});
%   colormap gray;
% 
%   fig_w = 12; 
%   fig_h = 6; 
% 
%   set(gcf, 'Color', 'w');
%   set(gcf, 'Units', 'centimeters');
%   set(gcf, 'PaperUnits', 'centimeters');
%   set(gcf, 'Position', [10, 10, fig_w, fig_h]);
%   set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
%   set(gcf, 'PaperSize', [fig_w, fig_h]);
%   if f == 7
%     paper_top_margin = 0.2;
%     set(gcf, 'Position', [10, 10, fig_w, fig_h+paper_top_margin]);
%     set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h+paper_top_margin]);
%     set(gcf, 'PaperSize', [fig_w, fig_h+paper_top_margin]);
%   end
%   set(gcf, 'PaperPositionMode', 'manual');
%    
% end

%% save figure and print to PDF
if save_figures
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  file_name_surfs = [{['fig_ideal_triplets_astdp' date_tag]}; ...
    {['fig_ideal_triplets_mstdp' date_tag]}; ...
	{['fig_ideal_triplets_mstdp_cae' date_tag]}];

  for f = 1:3
	  saveas(fig_surf_h(f), [file_name_surfs{f} FT_FIG]);
	  disp(['Image saved as "' file_name_surfs{f} FT_FIG '"']);

	  saveas(fig_surf_h(f), [file_name_surfs{f} FT_PDF]);
	  disp(['Image saved as "' file_name_surfs{f} FT_PDF '"']);
  end
end

%   file_name_surfs = [{['fig_ideal_triplets_astdp' date_tag]}; ...
%     {['fig_ideal_triplets_mstdp' date_tag]}; ...
%     {['fig_ideal_triplets_astdp_est' date_tag]}; ...
%     {['fig_ideal_triplets_mstdp_est_apx' date_tag]}; ...
%     {['fig_ideal_triplets_mstdp_est' date_tag]}; ...
%     {['fig_ideal_triplets_astdp_est_error' date_tag]}; ...
%     {['fig_ideal_triplets_mstdp_est_apx_error' date_tag]}; ...
%     {['fig_ideal_triplets_mstdp_est_error' date_tag]}];
% FT_PDF = '-dpdf';
% print(fig_surf_h(f), file_name_surfs{f}, FT_PDF); %, '-r0');
% disp(['Image saved as "' file_name_surfs{f} '.pdf"']);