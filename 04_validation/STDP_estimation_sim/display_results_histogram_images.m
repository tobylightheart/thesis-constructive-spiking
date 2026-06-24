%% display_results_histogram_images.m
generate_histogram_matrices_gaussian;
fig_w = 12;
fig_h = 12;
cmap_inv_grey = [1:-1/127:0; 1:-1/127:0; 1:-1/127:0]'; 
ax_pos_col = [0.12,0.99,0.39,0.25; 0.56,0.99,0.39,0.25];

for w_IJ_hist_ind = 1:4
    if w_IJ_hist_ind == 1 || w_IJ_hist_ind == 3
        new_figure_window_resize;
    end
    for sd_ind = 1:sd_n
        ax = subplot(sd_n, 2, 2*(sd_ind-1)+2-rem(w_IJ_hist_ind,2));
        display_synapse_weight_histogram_image;
        ax.Position = ax_pos_col(2-rem(w_IJ_hist_ind,2),:) + [0,-0.295*sd_ind,0,0];

        if sd_ind == 1
            switch w_IJ_hist_ind
                case 1
                    title('addSTDP', 'FontWeight', 'Normal', 'FontSize', 11);
                case 2
                    title('Estimate', 'FontWeight', 'Normal', 'FontSize', 11);
                case 3
                    title('mSTDP', 'FontWeight', 'Normal', 'FontSize', 11);
                case 4
                    title('Estimate', 'FontWeight', 'Normal', 'FontSize', 11);
            end
        end
        if sd_ind ~= sd_n
            ax.XTickLabel = {};
        else
            h_xl = xlabel('\mu, mean \Delta{}t_{i,j} [ms]', 'FontSize', 11);
            h_xl.Position = h_xl.Position + [0,0.03,0];
        end
        if rem(w_IJ_hist_ind,2) 
            h_yl = ylabel('w_{i,j}[M]', 'FontSize', 11);
            h_yl.Units = 'Normalized';
            h_yl.Position = h_yl.Position+[0.03,0,0];
        else
            ax.YTickLabel = {};
            ax.YAxisLocation = 'right';
            h_yl = ylabel(['\sigma=' num2str(sd_Dt_pre(sd_ind)) 'ms'], 'FontSize', 11);
            h_yl.Units = 'Normalized';
            h_yl.Position = h_yl.Position+[-0.03,0,0];
        end
    end
end