%% format_spike_axes.m
ax = gca;
ax.FontSize = 10;
ax.YTick = [];
ax.XTick = -50:10:50;
ax.YColor = 'w';

xlabel('\Delta{}t_{i,j} [ms]', 'FontSize', 11);
ylabel('Presynaptic Neurons', 'Color', 'k', 'FontSize', 11);
ax.Position = ax.Position + [-0.05, 0.02, 0.1, 0.05];