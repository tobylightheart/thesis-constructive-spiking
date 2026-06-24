%% format_synapse_weight_histogram.m
hist_w.Normalization = 'probability';
hist_w.FaceColor = 0.3*[1 1 1];
hist_w.EdgeColor = 'none';
xlim([w_min-0.05, w_max+0.05]);
ax.FontSize = 10;
ax.XTick = w_min:0.25:w_max;