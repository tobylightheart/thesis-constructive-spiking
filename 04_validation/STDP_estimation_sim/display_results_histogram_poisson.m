%% display_results_histogram_poisson.m
fig_w = 12;
fig_h = 14;
ax_pos_col = [0.115,0.995,0.40,0.19; 0.55,0.995,0.40,0.19]; 
ax_pos_row_shift = -0.225;
bin_edges = w_min-0.01 : 0.02 : w_max+0.01;
ax_objects = gobjects(rate_n,1);
for stdp = [0,1]
    new_figure_window_resize;
    for r = 1:rate_n
        ax = subplot(rate_n,2,(r*2)-1);
        ax_objects(r) = ax;
        if stdp == 0
            hist_w = histogram(w_IJ_additive_STDP_record(:,r), bin_edges);
        else
            hist_w = histogram(w_IJ_multiplicative_STDP_record(:,r), bin_edges);
        end
        format_synapse_weight_histogram;
        ax.Position = ax_pos_col(1,:)+[0,ax_pos_row_shift*r,0,0];
        if r == 1
            if stdp == 0
                title('addSTDP', 'FontWeight', 'normal');
            else
                title('mSTDP', 'FontWeight', 'normal');
            end
        end
        if r ~= rate_n
            set(gca, 'XTickLabel', {});
        else
            h_xl = xlabel('w_{i,j}[M]');
            h_xl.Units = 'Normalized';
            h_xl.Position = h_xl.Position + [0,0.03,0];
        end
        ylabel('Frequency');
    end

    for r = 1:rate_n
        ax = subplot(rate_n,2,r*2);
        if stdp == 0
            hist_w = histogram(w_IJ_c_additive_STDP(:,r), bin_edges);
        else
            hist_w = histogram(w_IJ_c_multiplicative_STDP(:,r), bin_edges);
        end
        format_synapse_weight_histogram;
        ax.Position = ax_pos_col(2,:)+[0,ax_pos_row_shift*r,0,0];
        if r == 1
            title('Construction', 'FontWeight', 'normal');
        end
        if r ~= rate_n
            set(gca, 'XTickLabel', {});
        else
            h_xl = xlabel('w_{i,j}[M]');
            h_xl.Units = 'Normalized';
            h_xl.Position = h_xl.Position + [0,0.03,0];
        end
        if stdp == 0 %ax.YLim(2) < ax_objects(r).YLim(2)
            if r < rate_n
                ax.YLim = [0, 0.25]; %ax_objects(r).YLim;
                ax.YTick = 0:0.1:0.2; %ax_objects(r).YTick;
                ax_objects(r).YLim = [0, 0.25];
                ax_objects(r).YTick = 0:0.1:0.2;
            else
                ax.YLim = [0, 0.4]; %ax_objects(r).YLim;
                ax.YTick = 0:0.1:0.4; %ax_objects(r).YTick;
                ax_objects(r).YLim = [0, 0.4];
                ax_objects(r).YTick = 0:0.1:0.4;
            end
        else
            if r < rate_n
                ax.YLim = [0, 0.5]; %ax_objects(r).YLim;
                ax.YTick = 0:0.1:0.5; %ax_objects(r).YTick;
                ax_objects(r).YLim = [0, 0.5];
                ax_objects(r).YTick = 0:0.1:0.5;
            else
                ax.YLim = [0, 0.85]; %ax_objects(r).YLim;
                ax.YTick = 0:0.2:0.85; %ax_objects(r).YTick;
                ax_objects(r).YLim = [0, 0.85];
                ax_objects(r).YTick = 0:0.2:0.85;
            end
        end
        ax.YTickLabel = {};
        ax.YAxisLocation = 'right';
        h_yl = ylabel(['\lambda=' num2str(rate_poisson(r)*1000) 'Hz']);
        h_yl.Position = h_yl.Position+[-0.03,0,0];
    end
end