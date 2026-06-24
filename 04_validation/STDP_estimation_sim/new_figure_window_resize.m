%% new_figure_window_resize.m
figure_num = figure_num + 1;
fig = figure(figure_num);
fig.Color = 'w';
fig.Units = 'centimeters';
fig.PaperUnits = 'centimeters';
fig.Position = [fig.Position(1), fig.Position(2)-4, fig_w, fig_h];
fig.PaperPosition = [0, 0, fig_w, fig_h];
fig.PaperSize = [fig_w, fig_h];
fig.PaperPositionMode = 'manual';