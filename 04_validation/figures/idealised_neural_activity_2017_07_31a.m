
%% Idealised Neural Activity Simulation (simple)
%  additive STDP (addSTDP)
%  multiplicative STDP (mSTDP)
%  addSTDP constructive approximation
%  mSTDP constructive approximation

clearvars;
close all;
clc;

save_spike_figs = false;
save_surf_figs = true;

date_tag = datestr(now,'_yyyymmdd_HHMMSS');

%% parameters
Dt_pre = [-50:2:-2 , 2:2:50]'; % relative spike-times of presynaptic neurons
n_pre = length(Dt_pre);        % number of presynaptic neurons

t_p = Dt_pre<0;      % logical vector for positive STDP updates
t_n = Dt_pre>=0;     % logical vector for negative STDP updates

n_post_astdp = 1; % number of postsynaptic neurons with addSTDP
n_post_mstdp = 1; % number of postsynaptic neurons with mSTDP

n_post_c = 0; % initial number of postsynaptic neurons constructed

w_max = 1;    % maximum synapse weight
w_min = 0;    % minimum synapse weight
w_mu = (w_max-w_min)/2; % initial weight mean
w_0 = w_mu*ones(n_pre,1);

w_astdp = w_0;  % initial weight
w_mstdp = w_0;

% STDP parameters additive and multiplicative) 
A_p = 0.015;     % STDP curve positive amplitude
A_n = 0.015;     % STDP curve negative amplitude
STDP_tau = 20;  % STDP curve time constant (tau_p = tau_n)

% Spike-Timing-Dependent Construction parameters
T_p = 2.5*STDP_tau;   % time-window (positive/potentiation)
T_n = 2.5*STDP_tau;   % time-window (negative/depression)

%% neuron activity
iter = 50;   % number of plasticity iterations

%% numerical evaluation
w_astdp_record = zeros(n_pre,iter+1);
w_mstdp_record = zeros(n_pre,iter+1);
w_astdp_est_record = zeros(n_pre,iter+1);
w_mstdp_est_record = zeros(n_pre,iter+1);
w_mstdp_est_apx_record = zeros(n_pre,iter+1);

w_astdp_record(:,1) = w_0;
w_mstdp_record(:,1) = w_0;
w_astdp_est_record(:,1) = w_0;
w_mstdp_est_record(:,1) = w_0;
w_mstdp_est_apx_record(:,1) = w_0;

for m = 1:iter
  w_astdp(t_p) = min(w_max, w_astdp(t_p) + A_p.*exp(Dt_pre(t_p)/STDP_tau));
  w_astdp(t_n) = max(w_min, w_astdp(t_n) - A_n.*exp(-Dt_pre(t_n)/STDP_tau));  
  
  w_mstdp(t_p) = w_mstdp(t_p) ...
    + (w_max-w_mstdp(t_p)).*A_p.*exp(Dt_pre(t_p)/STDP_tau);    
  w_mstdp(t_n) = w_mstdp(t_n) ...
    + (w_min-w_mstdp(t_n)).*A_n.*exp(-Dt_pre(t_n)/STDP_tau);
  
  w_astdp_record(:, m+1) = w_astdp;
  w_mstdp_record(:, m+1) = w_mstdp;    
  
  n_post_c = n_post_c + 1;
  
  % compute the expected weight for aSTDP synapses
  w_astdp_est_record(t_n,n_post_c+1) = max(w_min, ...
    w_0(t_n) - m * A_n * exp(-Dt_pre(t_n)/STDP_tau));
  w_astdp_est_record(t_p,n_post_c+1) = min(w_max, ...
    w_0(t_p) + m * A_p * exp(Dt_pre(t_p)/STDP_tau));  

  % compute the expected weight for mSTDP synapses  
  % exact iteration
  w_mstdp_est_record(t_n,n_post_c+1) = w_min ...
    + (w_0(t_n) - w_min).*(1 - A_n*exp(-Dt_pre(t_n)/STDP_tau)).^m;
  w_mstdp_est_record(t_p,n_post_c+1) = w_max ...
    + (w_0(t_p) - w_max).*(1 - A_p*exp(Dt_pre(t_p)/STDP_tau)).^m;  
  
  % continuous iteration approximation
  w_mstdp_est_apx_record(t_n,n_post_c+1) = w_min ...
    + (w_0(t_n)-w_min) .* exp(-m * A_n*exp(-Dt_pre(t_n)/STDP_tau));
  w_mstdp_est_apx_record(t_p,n_post_c+1) = w_max ...
    + (w_0(t_p)-w_max) .* exp(-m * A_p*exp(Dt_pre(t_p)/STDP_tau));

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
num_figs_surf = 3;
num_box = 0;

%% display results
% clc;
% close all;

% plot the incoming spike train
fig_ideal_pairs = figure(num_figs_surf+num_box+1);
hold on;

%plot(f_post(1)*[1 1]-mu_post_delay, [0 n_pre+1.5], '--', 'Color', 0.7*[1,1,1]);
Dt_min = min(Dt_pre);
Dt_max = max(Dt_pre);

for n = 1:n_pre
  plot([Dt_pre(n) Dt_pre(n)], [n n+0.5], 'k');
  plot([Dt_min-1 Dt_max+1], [n n], 'k');
end  

ylim([-1 n_pre+2]);
xlim([Dt_min-1 Dt_max+1]);

set(gca, FS, f_size, FN, f_name);
set(gca, 'YTick', [], 'XTick', -50:10:50); %'YColor', 'w');
set(gca, 'YColor', 'w');

xlabel('\Delta{}t_{i,j} [ms]', FS, 11, FN, f_name);
ylabel('Presynaptic Neurons', 'Color', 'k', FS, 11, FN, f_name);

set(gca, 'Position', get(gca,'Position') + [-0.05, 0.02, 0.1, 0.05]);

% 
% ax_neurons_h = subplot(1,2,1);
% set(ax_neurons_h,'Position', [0,0,0.1,1]);
% 
% ax_lines_h_new = subplot(1,2,2);
% set(ax_lines_h_new, 'Position', ax_lines_pos);
% 
% Dt_min = min(Dt_pre);
% Dt_max = max(Dt_pre);
% 
% for n = 1:n_pre
%   line([Dt_pre(n) Dt_pre(n)], [n n+0.5], 'Color', 'k');
%   line([Dt_min-1 Dt_max+1], [n n], 'Color', 'k');
% end  
% 
% ylim([-1 n_pre+2]);
% xlim([Dt_min-1 Dt_max+1]);
% 
% set(gca, FS, f_size, FN, f_name);
% set(gca, 'YTick', [], 'XTick', -50:25:50); %'YColor', 'w');
% set(gca, 'YColor', 'w');
% 
% xlabel('\Delta{}t_{i,j} [ms]', FS, f_size, FN, f_name);
% ylabel('Presynaptic Neurons', 'Color', 'k', FS, f_size, FN, f_name);
% 
% set(fig_ideal_pairs, 'CurrentAxes', ax_neurons_h);
% for n = 1:n_pre
%     line(Dt_min-4, n-0.5, ... %'Units', 'data', ...
%       'Color', 'k', 'Marker', 'o', ...
%       'MarkerSize', 5, 'LineWidth', 1);
% end
% axis off;

%text(48,-3.5,'t^{(f)}_{j}');
%plot(f_pre(f_pre<=event_length),spike_neuron,'k.');

%box on;
%grid on;
fig_w = 12; %10;
fig_h = 10; %8;

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

%% save figure and print to PDF
if save_spike_figs
  FT_PDF = '.pdf';
  FT_FIG = '.fig';
  file_name_ideal_pairs = ['fig_ideal_pairs' date_tag];

  saveas(fig_ideal_pairs, [file_name_ideal_pairs FT_FIG]);
  disp(['Image saved as "' file_name_ideal_pairs FT_FIG '"']);
  
  saveas(fig_ideal_pairs, [file_name_ideal_pairs FT_PDF]);
  disp(['Image saved as "' file_name_ideal_pairs FT_PDF '"']);

%   FT_PDF = '-dpdf';
%   print(fig_ideal_pairs, file_name_ideal_pairs, FT_PDF); %, '-r0');
%   disp(['Image saved as "' file_name_ideal_pairs '.pdf"']);
end

%% display plots for deterministic pre- and postsynaptic spike times
% (plus simulation option 7: postsynpatic LIF neuron model with 
% deterministic presynaptic spike times)
% plot 1: ratio weight change from additive plasticity
% plot 2: ratio weight change from multiplicative plasticity
% plot 3: ratio weight change from additive construction
% plot 4: ratio weight change from multiplicative construction
% plot 5: ratio weight change from (exact) multiplicative construction
% plot 6: difference between additive plasticity and constructive
% plot 7: difference between multiplicative plasticity and constructive
% plot 8: difference between (exact) multiplicative plasticity and constructive

surf_title(1) = {'Additive STDP'};
surf_title(2) = {'Construction'};
surf_title(3) = {'Multiplicative STDP'};
surf_title(4) = {'Construction'};
surf_title(5) = {'Continuous-m Approximation'};
surf_title(6) = {'Residual Error'};
surf_title(7) = {'Residual Error'};
surf_title(8) = {'Residual Error'};

surf_xlabel(1) = {'\Delta{}t_{i,j} [ms]'};
surf_xlabel(2) = surf_xlabel(1);
surf_xlabel(3) = surf_xlabel(1);
surf_xlabel(4) = surf_xlabel(1);
surf_xlabel(5) = surf_xlabel(1);
surf_xlabel(6) = surf_xlabel(1);
surf_xlabel(7) = surf_xlabel(1);
surf_xlabel(8) = surf_xlabel(1);

surf_ylabel(1) = {'Iteration, m '};
surf_ylabel(2) = surf_ylabel(1);
surf_ylabel(3) = surf_ylabel(1);
surf_ylabel(4) = surf_ylabel(1);
surf_ylabel(5) = surf_ylabel(1);
surf_ylabel(6) = surf_ylabel(1);
surf_ylabel(7) = surf_ylabel(1);
surf_ylabel(8) = surf_ylabel(1);

surf_zlabel(1) = {'w_{i,j}[m]'};
surf_zlabel(2) = {'w^{c}_{i,j}[m]'};
surf_zlabel(3) = surf_zlabel(1);
surf_zlabel(4) = surf_zlabel(2);
surf_zlabel(5) = surf_zlabel(2);
surf_zlabel(6) = {'e_{i,j}[m]'};
surf_zlabel(7) = surf_zlabel(6);
surf_zlabel(8) = surf_zlabel(6);

% x-axis: relative presynaptic spike-timing
surf_x(1) = {Dt_pre};
surf_x(2) = {Dt_pre};
surf_x(3) = {Dt_pre};
surf_x(4) = {Dt_pre};
surf_x(5) = {Dt_pre};
surf_x(6) = {Dt_pre};
surf_x(7) = {Dt_pre};
surf_x(8) = {Dt_pre};

% y-axis: number of STDP iterations
surf_y(1) = {0:5:iter};
surf_y(2) = {0:5:iter};
surf_y(3) = {0:5:iter};
surf_y(4) = {0:5:iter};
surf_y(5) = {0:5:iter};
surf_y(6) = {0:5:iter};
surf_y(7) = {0:5:iter};
surf_y(8) = {0:5:iter};

% z-axis plot 1: fraction weight change from addSTDP
% z-axis plot 2: fraction weight change from mSTDP
% z-axis plot 3: fraction weight change from addSTDP construction
% z-axis plot 4: fraction weight change from mSTDP construction
% z-axis plot 5: fraction weight change from (exact) mSTDP construction
% z-axis plot 6: error between addSTDP and construction
% z-axis plot 7: error between mSTDP and approximate constructive
% z-axis plot 8: error between mSTDP and (exact) construction
surf_z(1,1) = {(w_astdp_record(t_p,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_p)*ones(1,floor(iter/5)+1)))'};
surf_z(1,2) = {(w_astdp_record(t_n,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_n)*ones(1,floor(iter/5)+1)))'};

surf_z(2,1) = {(w_astdp_est_record(t_p,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_p)*ones(1,floor(iter/5)+1)))'};
surf_z(2,2) = {(w_astdp_est_record(t_n,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_n)*ones(1,floor(iter/5)+1)))'};  
  
surf_z(3,1) = {(w_mstdp_record(t_p,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_p)*ones(1,floor(iter/5)+1)))'};
surf_z(3,2) = {(w_mstdp_record(t_n,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_n)*ones(1,floor(iter/5)+1)))'};

surf_z(4,1) = {(w_mstdp_est_record(t_p,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_p)*ones(1,floor(iter/5)+1)))'};
surf_z(4,2) = {(w_mstdp_est_record(t_n,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_n)*ones(1,floor(iter/5)+1)))'};
  
surf_z(5,1) = {(w_mstdp_est_apx_record(t_p,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_p)*ones(1,floor(iter/5)+1)))'};
surf_z(5,2) = {(w_mstdp_est_apx_record(t_n,1:5:(iter+1),1))'};% ...
  %./ (w_0(t_n)*ones(1,floor(iter/5)+1)))'};

surf_z(6,1) = {surf_z{2,1} - surf_z{1,1}};
surf_z(6,2) = {surf_z{2,2} - surf_z{1,2}};

surf_z(7,1) = {surf_z{4,1} - surf_z{3,1}};
surf_z(7,2) = {surf_z{4,2} - surf_z{3,2}};

surf_z(8,1) = {surf_z{5,1} - surf_z{3,1}};
surf_z(8,2) = {surf_z{5,2} - surf_z{3,2}};

surf_az(1) = {10}; 
surf_az(2) = surf_az(1);
surf_az(3) = surf_az(1);
surf_az(4) = surf_az(1);
surf_az(5) = surf_az(1);
surf_az(6) = {5}; 
surf_az(7) = {5}; 
surf_az(8) = {-10}; 


surf_el(1) = {40}; 
surf_el(2) = surf_el(1);
surf_el(3) = surf_el(1);
surf_el(4) = surf_el(1);
surf_el(5) = surf_el(1);
surf_el(6) = {30};
surf_el(7) = {30}; 
surf_el(8) = {40};

ax_surf_h = zeros(num_figs_surf,1);
xl_h = zeros(num_figs_surf,1);
yl_h = zeros(num_figs_surf,1);
zl_h = zeros(num_figs_surf,1);

%% additive STDP and estimate
%close all;

fig_surfs(1) = figure;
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
  hold on;
  surf(surf_x{f}(t_p), surf_y{f}, surf_z{f,1});
  surf(surf_x{f}(t_n), surf_y{f}, surf_z{f,2});
  
  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
  yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
  %zlabel(surf_zlabel{f}, 'Interpreter', 'latex', FS, f_size, FN, f_name);
  zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);

  set(gca, FS, f_size, FN, f_name);
  set(gca, 'YTick', 0:10:iter);
  set(gca, 'XTick', Dt_min:25:Dt_max);
  set(gca, 'ZTick', 0:0.2:1);
  
  zlim([0 1]);
  ylim([0 50]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 1
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.02, 0.025, -0.005]);
  else
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.015, 0.02, 0.025, -0.005]);
  end
  set(xl_h(f),'Unit','Normalized');
  set(xl_h(f),'Position',get(xl_h(f),'Position') + [0.00,0.005,0]);
  set(yl_h(f),'Unit','Normalized');
  set(yl_h(f),'Position',get(yl_h(f),'Position') + [-0.025,-0.125,0]);
  set(zl_h(f),'Unit','Normalized');
  set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.03,0.25,0]);
  
end

%% multiplicative STDP and estimate
%close all;

fig_surfs(2) = figure;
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
  hold on;
  surf(surf_x{f}(t_p), surf_y{f}, surf_z{f,1});
  surf(surf_x{f}(t_n), surf_y{f}, surf_z{f,2});
  
  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
  yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
  %zlabel(surf_zlabel{f}, 'Interpreter', 'latex', FS, f_size, FN, f_name);
  zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);

  set(gca, FS, f_size, FN, f_name);
  set(gca, 'YTick', 0:10:iter);
  set(gca, 'XTick', Dt_min:25:Dt_max);
  set(gca, 'ZTick', 0:0.2:1);
  
  zlim([0 1]);
  ylim([0 50]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 3
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.02, 0.025, -0.005]);
  else
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.015, 0.02, 0.025, -0.005]);
  end
  set(xl_h(f),'Unit','Normalized');
  set(xl_h(f),'Position',get(xl_h(f),'Position') + [0.00,0.005,0]);
  set(yl_h(f),'Unit','Normalized');
  set(yl_h(f),'Position',get(yl_h(f),'Position') + [-0.025,-0.125,0]);
  set(zl_h(f),'Unit','Normalized');
  set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.03,0.25,0]);
  
end

%% multiplicative STDP continuous approximation and residual error
%close all;
%clc;

fig_surfs(3) = figure;
fig_w = 14; 
fig_h = 8; 

set(gcf, 'Color', 'w');
set(gcf, 'Units', 'centimeters');
set(gcf, 'PaperUnits', 'centimeters');
set(gcf, 'Position', [10, 10, fig_w, fig_h]);
set(gcf, 'PaperPosition', [0, 0, fig_w, fig_h]);
set(gcf, 'PaperSize', [fig_w, fig_h]);
set(gcf, 'PaperPositionMode', 'manual');

sp = 0;
for f = [5,8]
  sp = sp+1;
  ax_surf_h(f) = subplot(1,2,sp);
  hold on;
  if f == 8
    surf(surf_x{f}(t_p), surf_y{f}, surf_z{f,1} * 1e3);
    surf(surf_x{f}(t_n), surf_y{f}, surf_z{f,2} * 1e3);
  else
    surf(surf_x{f}(t_p), surf_y{f}, surf_z{f,1});
    surf(surf_x{f}(t_n), surf_y{f}, surf_z{f,2});
  end
  
  title(surf_title(f), FS, f_size, FN, f_name, FW, f_weight);  
  xl_h(f) = xlabel(surf_xlabel{f}, FS, f_size, FN, f_name);
  yl_h(f) = ylabel(surf_ylabel{f}, FS, f_size, FN, f_name, 'Rotation', 90);
  %zlabel(surf_zlabel{f}, 'Interpreter', 'latex', FS, f_size, FN, f_name);
  if f == 8
    zl_h(f) = zlabel([surf_zlabel{f} ' (\times{}10^{-3})'], ...
        FS, f_size, FN, f_name);
  else
    zl_h(f) = zlabel(surf_zlabel{f}, FS, f_size, FN, f_name);
  end

  set(gca, FS, f_size, FN, f_name);
  set(gca, 'YTick', 0:10:iter);
  set(gca, 'XTick', Dt_min:25:Dt_max);

  
  if f == 5
	set(gca, 'ZTick', 0:0.2:1);
    zlim([0 1]);
  end
  ylim([0 50]);
  
  view(surf_az{f},surf_el{f});
  colormap gray;
  grid on;
  
  if f == 5
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [-0.035, 0.02, 0.025, -0.005]);
    set(yl_h(f),'Units','Normalized');
    set(yl_h(f),'Position',get(yl_h(f),'Position') + [-0.025,-0.125,0]);
	set(zl_h(f),'Unit','Normalized');
	set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.038,0.25,0]);
  else
    set(ax_surf_h(f),'Position', ...
      get(ax_surf_h(f),'Position') + [0.015, 0.02, 0.025, -0.005]);
    set(yl_h(f),'Units','Normalized');
    set(yl_h(f),'Position',get(yl_h(f),'Position') + [-0.08,0.205,0]);
  	set(zl_h(f),'Unit','Normalized');
	set(zl_h(f),'Position',get(zl_h(f),'Position') + [0.04,0.08,0]);
  end
  set(xl_h(f),'Units','Normalized');
  set(xl_h(f),'Position',get(xl_h(f),'Position') + [0,0.005,0]);
  
end



%% save figure and print to PDF
if save_surf_figs
  FT_FIG = '.fig';
  FT_PDF = '.pdf';

  file_name_surfs = [{['fig_ideal_pairs_astdp' date_tag]}; ...
    {['fig_ideal_pairs_mstdp' date_tag]}; ...    
    {['fig_ideal_pairs_mstdp_cae' date_tag]};];
  
%   file_name_surfs = [{['fig_ideal_pairs_astdp' date_tag]}; ...
%     {['fig_ideal_pairs_astdp_est' date_tag]}; ...    
%     {['fig_ideal_pairs_mstdp' date_tag]}; ...
%     {['fig_ideal_pairs_mstdp_est_apx' date_tag]}; ...
%     {['fig_ideal_pairs_mstdp_est' date_tag]}; ...
%     {['fig_ideal_pairs_astdp_est_error' date_tag]}; ...
%     {['fig_ideal_pairs_mstdp_est_error' date_tag]}; ...
%     {['fig_ideal_pairs_mstdp_est_apx_error' date_tag]}];

  for f = 1:num_figs_surf
  saveas(fig_surfs(f), [file_name_surfs{f} FT_FIG]);
  disp(['Image saved as "' file_name_surfs{f} FT_FIG '"']);
  
  saveas(fig_surfs(f), [file_name_surfs{f} FT_PDF]);
  disp(['Image saved as "' file_name_surfs{f} FT_PDF '"']);

%   FT_PDF = '-dpdf';
%   print(fig_surf_h(f), file_name_surfs{f}, FT_PDF); %, '-r0');
%   disp(['Image saved as "' file_name_surfs{f} '.pdf"']);
  end
end