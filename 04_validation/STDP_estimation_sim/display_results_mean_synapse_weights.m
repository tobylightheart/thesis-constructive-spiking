%% display_results_mean_synapse_weights.m
fig_w = 12;
fig_h =  8;
lc_grey = [0.1*[1,1,1]; 0.5*[1,1,1]; 0.7*[1,1,1]];

w_IJ_mean = zeros(mu_n,sd_n,4);
w_IJ_mean(:,:,1) = reshape(mean(w_IJ_additive_STDP_record),[mu_n,sd_n]);
w_IJ_mean(:,:,2) = reshape(mean(w_IJ_c_additive_STDP),[mu_n,sd_n]);
w_IJ_mean(:,:,3) = reshape(mean(w_IJ_multiplicative_STDP_record),[mu_n,sd_n]);
w_IJ_mean(:,:,4) = reshape(mean(w_IJ_c_multiplicative_STDP),[mu_n,sd_n]);

for stdp = 0:1
    new_figure_window_resize;
    ax = subplot(2,1,1);    % top axes: mean weights
    box on;
    for sd_ind = 1:sd_n
        line(mu_Dt_pre', w_IJ_mean(:,sd_ind,2*stdp+1), 'Color', lc_grey(sd_ind,:), 'LineStyle', 'none', 'Marker', 'd', 'MarkerSize', 3);
        line(mu_Dt_pre', w_IJ_mean(:,sd_ind,2*stdp+2), 'Color', lc_grey(sd_ind,:), 'LineStyle', 'none', 'Marker', '+', 'MarkerSize', 5);
    end
    xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);
    ax.XTickLabels = {};
    ylabel('Mean w[M]')
    if stdp == 0
        ylim([w_min-0.05, w_max+0.05]);        
        ax.YTick = w_min:0.25:w_max;
        h_leg = legend('addSTDP', 'Estimate');
    else
        ylim([0.20, 0.80]);        
        ax.YTick = 0.25:0.25:0.75;
        h_leg = legend('mSTDP', 'Estimate');
    end
    ax.Units = 'Normalized';
    ax.Position = ax.Position+[0.0,0.01,0.05,0.05];
    h_leg.Units = 'Normalized';
    h_leg.Position = h_leg.Position+[0.015,0.02,0.0,0.0];

    ax = subplot(2,1,2);    % bottom axes: residual mean estimation weight 
    box on;
    for sd_ind = 1:sd_n
        if stdp == 0
            line(mu_Dt_pre', w_IJ_mean(:,sd_ind,2*stdp+2) - w_IJ_mean(:,sd_ind,2*stdp+1), 'Color', lc_grey(sd_ind,:), 'Marker', '+');
        else
            line(mu_Dt_pre', 1e3*(w_IJ_mean(:,sd_ind,2*stdp+2) - w_IJ_mean(:,sd_ind,2*stdp+1)), 'Color', lc_grey(sd_ind,:), 'Marker', '+');
        end
    end
    xlim([mu_Dt_pre(1)-1, mu_Dt_pre(end)+1]);
    h_xl = xlabel('\mu, mean \Delta{}t_{i,j} [ms]');
    h_leg = legend('\sigma{}=1ms', '\sigma{}=2ms', '\sigma{}=5ms');
    if stdp == 0
        ylim([-0.044, 0.064]);
        ax.YTick = -0.04:0.02:0.06;
        h_yl = ylabel('Difference');
    else
        ylim([-2.2, 3.2]);
        set(gca, 'YTick', -2:1:3);
        h_yl = ylabel('Difference (\times{}10^{-3})');
        h_leg.Location = 'NorthWest';
    end
    ax.Units = 'Normalized';
    ax.Position = ax.Position+[0.0,0.04,0.05,0.05];
    h_xl.Units = 'Normalized';
    h_xl.Position = h_xl.Position+[0.0,0.045,0.0];
    h_yl.Units = 'Normalized';
    h_yl.Position = h_yl.Position+[0.0,0.0,0.0];
    h_leg.Units = 'Normalized';
    if stdp == 0
        h_leg.Position = h_leg.Position+[0.015,0.02,0.0,0.0];
    else
        h_leg.Position = h_leg.Position+[-0.015,0.02,0.0,0.0];
    end
end