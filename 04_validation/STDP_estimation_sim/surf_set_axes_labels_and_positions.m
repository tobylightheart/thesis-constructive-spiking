%% surf_set_axes_labels_and_positions.m
colormap gray;
grid on;
view(surf_view);
title(surf_title, 'FontSize', 11, 'FontWeight', 'normal');  
h_label(1) = xlabel(surf_labels{1}, 'FontSize', 11);
h_label(2) = ylabel(surf_labels{2}, 'FontSize', 11, 'Rotation', 90);
h_label(3) = zlabel(surf_labels{3}, 'FontSize', 11);
ax.FontSize = 10;
ax.XTick = surf_xticks;
ax.YTick = surf_yticks;
ax.ZTick = surf_zticks;
xlim(surf_xlim);
ylim(surf_ylim);
zlim(surf_zlim);
ax.Position = ax.Position + pos_adj_ax;
for k = 1:3
    h_label(k).Units = 'Normalized';
    h_label(k).Position = h_label(k).Position + pos_adj_label(k,:);
end