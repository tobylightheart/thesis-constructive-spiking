% Computation time measurements

clear all;
%close all;
clc;

%% simulation parameters

% number of presynaptic neurons
n_pre = [1e0, 1e1, 1e2*(1:5:10), 1e3*(1:2:10), 1e4*(1:10), 1e5*(1:0.5:10)]; 

% number of simulations
n_n_pre = size(n_pre,2);
n_sim = 1;

w_max = 1;    % maximum synapse weight
w_min = 0;    % minimum synapse weight
w_mu = (w_max-w_min)/2; % initial weight mean

% Spike-Timing-Dependent Plasticity parameters
% Note: both additive and multiplicative STDP
A_p = 0.01;
A_n = 0.01;
STDP_tau = 20;

t_d = 50;
m = 50;

astdp_pre_post_t = zeros(n_n_pre,n_sim);
mstdp_pre_post_t = zeros(n_n_pre,n_sim);
mstdp_apx_pre_post_t = zeros(n_n_pre,n_sim);

astdp_post_pre_t = zeros(n_n_pre,n_sim);
mstdp_post_pre_t = zeros(n_n_pre,n_sim);
mstdp_apx_post_pre_t = zeros(n_n_pre,n_sim);

astdp_ppp_t = zeros(n_n_pre,n_sim);
mstdp_ppp_t = zeros(n_n_pre,n_sim);
mstdp_apx_ppp_t = zeros(n_n_pre,n_sim);

% repeat simulations to find average
for ns = 1:n_sim
% for each number of presynaptic neurons
for np = 1:n_n_pre

  w_0 = w_mu*ones(n_pre(np),1);
  w_astdp_c = rand(n_pre(np),1);
  w_mstdp_c = rand(n_pre(np),1);
  w_mstdp_cex = rand(n_pre(np),1);
  
%% simulate pre-post spikes
  f_pre = t_d*rand(n_pre(np),1);
  f_post = t_d;

  f_Dt = f_post-f_pre;
  a = A_p*exp(-f_Dt/STDP_tau);
  
  % expected weight for aSTDP synapses
  tic;
  %a = A_p*exp(-f_Dt/STDP_tau);
  w_astdp_c = min(w_max, w_0 + m*a);
  astdp_pre_post_t(np,ns) = toc;

  % exact expected weight for mSTDP synapse
  tic;
  %a = A_p*exp(-f_Dt/STDP_tau);
  w_mstdp_cex = w_max + (w_0-w_max) .* (1-a).^m;   
  mstdp_pre_post_t(np,ns) = toc;
  
  % simple approximation of the expected weight for mSTDP synapses
  tic;
  %a = A_p*exp(-f_Dt/STDP_tau);
  w_mstdp_c = w_max + (w_0-w_max) .* exp(-m*a);
  mstdp_apx_pre_post_t(np,ns) = toc;
 
%% simulate post-pre spikes
  f_pre = t_d*rand(n_pre(np),1);
  f_post = 0;

  f_Dt = f_post-f_pre;  
  b = A_n*exp(f_Dt/STDP_tau);
  
  % expected weight for aSTDP synapses
  tic;
  %b = A_n*exp(f_Dt/STDP_tau);
  w_astdp_c = max(w_min, w_0 - m*b);
  astdp_post_pre_t(np,ns) = toc;
  
 % exact expected weight for mSTDP synapse
  tic;
  %b = A_n*exp(f_Dt/STDP_tau);
  w_mstdp_cex = w_min + (w_0-w_min) .* (1-b).^m;
  mstdp_post_pre_t(np,ns) = toc;
  
  % simple approximation of the expected weight for mSTDP synapses
  tic;
  %b = A_n*exp(f_Dt/STDP_tau);
  w_mstdp_c = w_min + (w_0-w_min) .* exp(-m*b);
  mstdp_apx_post_pre_t(np,ns) = toc;
  
%% simulate pre-post-pre spikes
  f_pre = [t_d*rand(n_pre(np),1), t_d+t_d*rand(n_pre(np),1)];
  f_post = t_d;

  f_Dt(:,1) = f_post-f_pre(:,1);
  a = A_p*exp(-f_Dt(:,1)/STDP_tau);
  
  f_Dt(:,2) = f_post-f_pre(:,2);
  b = A_n*exp(f_Dt(:,2)/STDP_tau);
  
  % expected weight for aSTDP synapses

%  ind_p = (a>b);
%  ind_n = (a<b);
%  ind_e = (a==b);
%  w_astdp_c(ind_p) = min(w_max, w_0(ind_p)+m*(a(ind_p)-b(ind_p)));
%  w_astdp_c(ind_n) = max(w_min, w_0(ind_n)+m*(a(ind_n)-b(ind_n)));
%  w_astdp_c(ind_e) = w_0(ind_e);

%  w_astdp_c((a>b)) = min(w_max, w_0((a>b))+m*(a((a>b))-b((a>b))));
%  w_astdp_c((a<b)) = max(w_min, w_0((a<b))+m*(a((a<b))-b((a<b))));
%  w_astdp_c((a==b)) = w_0((a==b));
  
  tic;
  %a = A_p*exp(-f_Dt(:,1)/STDP_tau);
  %b = A_n*exp(f_Dt(:,2)/STDP_tau);
  w_astdp_c = max(w_min, min(w_max, w_0+m*(a-b)));
  astdp_ppp_t(np,ns) = toc;

  % exact expected weight for mSTDP synapse
  tic;
  %a = A_p*exp(-f_Dt(:,1)/STDP_tau);
  %b = A_n*exp(f_Dt(:,2)/STDP_tau);
  ex_c = (w_max*a.*(1-b) + w_min*b)./(1 - (1-a).*(1-b));
  w_mstdp_cex = (w_0 - ex_c).* ((1-a).^m) .* ((1-b).^m) + ex_c;
  mstdp_ppp_t(np,ns) = toc;
  
  % simple approximation of the expected weight for mSTDP synapses
  
  tic;
  %a = A_p*exp(-f_Dt(:,1)/STDP_tau);
  %b = A_n*exp(f_Dt(:,2)/STDP_tau);
  w_asymp = (w_max*a + w_min*b)./(a+b);
  w_mstdp_c = w_asymp + (w_0-w_asymp) .* exp(-m*(a+b));
  mstdp_apx_ppp_t(np,ns) = toc;

end % number of presynaptic neurons for-loop
end % number simulations for-loop


%% display results
clc;
%close all;

% change display parameters
FS = 'FontSize';
f_size = 12;
FN = 'FontName';
f_name = 'Arial';

figure;
plot(1:1000:n_pre(np),w_astdp_c(1:1000:n_pre(np)),'k.');

figure;
hold on;
%set(gca, 'XScale', 'log');
plot(n_pre, mean(astdp_pre_post_t,2), 'k-', 'LineWidth', 2);
plot(n_pre, mean(mstdp_pre_post_t,2), 'k--', 'LineWidth', 2);
plot(n_pre, mean(mstdp_apx_pre_post_t,2), 'k:', 'LineWidth', 2);
%title('pre-post spike order');
legend('aSTDP', 'mSTDP', 'mSTDP approx.', 'Location', 'NorthWest');
set(gca, FS, f_size, FN, f_name);
xlabel('# Synapses', FS, f_size, FN, f_name);
ylabel('Time (s)', FS, f_size, FN, f_name);

set(gcf, 'PaperUnits','centimeters');
set(gcf, 'PaperSize', [10 8]);
set(gcf, 'PaperPositionMode', 'manual');
set(gcf, 'PaperPosition',[0 0.1 10 8]);

%saveas(gcf,'ideal_comp_time_pre_post.pdf');

figure;
plot(1:1000:n_pre(np),w_mstdp_cex(1:1000:n_pre(np)),'k.');

figure;
hold on;
%set(gca, 'XScale', 'log');
plot(n_pre, mean(astdp_post_pre_t,2), 'k-', 'LineWidth', 2);
plot(n_pre, mean(mstdp_post_pre_t,2), 'k--', 'LineWidth', 2);
plot(n_pre, mean(mstdp_apx_post_pre_t,2), 'k:', 'LineWidth', 2);
%title('post-pre spike order');
legend('aSTDP', 'mSTDP', 'mSTDP approx.', 'Location', 'NorthWest');
set(gca, FS, f_size, FN, f_name);
xlabel('# Synapses', FS, f_size, FN, f_name);
ylabel('Time (s)', FS, f_size, FN, f_name);

set(gcf, 'PaperUnits','centimeters');
set(gcf, 'PaperSize', [10 8]);
set(gcf, 'PaperPositionMode', 'manual');
set(gcf, 'PaperPosition',[0 0.1 10 8]);

%saveas(gcf,'ideal_comp_time_post_pre.pdf');

figure;
plot(1:1000:n_pre(np),w_mstdp_c(1:1000:n_pre(np)),'k.');

figure;
hold on;
%set(gca, 'XScale', 'log');
plot(n_pre, mean(astdp_ppp_t,2), 'k-', 'LineWidth', 2);
plot(n_pre, mean(mstdp_ppp_t,2), 'k--', 'LineWidth', 2);
plot(n_pre, mean(mstdp_apx_ppp_t,2), 'k:', 'LineWidth', 2);
%title('pre-post-pre spike order');
legend('aSTDP', 'mSTDP', 'mSTDP approx.', 'Location', 'NorthWest');
set(gca, FS, f_size, FN, f_name);
xlabel('# Synapses', FS, f_size, FN, f_name);
ylabel('Time (s)', FS, f_size, FN, f_name);

set(gcf, 'PaperUnits','centimeters');
set(gcf, 'PaperSize', [10 8]);
set(gcf, 'PaperPositionMode', 'manual');
set(gcf, 'PaperPosition',[0 0.1 10 8]);

%saveas(gcf,'ideal_comp_time_pre_post_pre.pdf');

figure;
plot(1:1000:n_pre(np),w_mstdp_c(1:1000:n_pre(np))-w_mstdp_cex(1:1000:n_pre(np)),'k.');

