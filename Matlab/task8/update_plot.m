function update_plot(handles)
    xmin = str2num(get(handles.edit_xmin, 'String'));
    step = str2num(get(handles.edit_step, 'String'));
    xmax = str2num(get(handles.edit_xmax, 'String'));

    if isempty(xmin) || isempty(step) || isempty(xmax) || step <= 0 || xmin >= xmax
        return;
    end

    x = xmin:step:xmax;

    c_sin = handles.color_sin;
    c_cos = handles.color_cos;
    c_tg  = handles.color_tg;

    axes(handles.axes1);
    cla reset;
    hold on;

    legend_str = {};
    plotted_any = false;

    if get(handles.check_sin, 'Value') == 1
        plot(x, sin(x), c_sin, 'LineWidth', 1.5);
        legend_str{end+1} = 'sin(x)';
        plotted_any = true;
    end

    if get(handles.check_cos, 'Value') == 1
        plot(x, cos(x), c_cos, 'LineWidth', 1.5);
        legend_str{end+1} = 'cos(x)';
        plotted_any = true;
    end

    if get(handles.check_tg, 'Value') == 1
        y_tg = tan(x);
        y_tg(abs(y_tg) > 10) = NaN;
        plot(x, y_tg, c_tg, 'LineWidth', 1.5);
        legend_str{end+1} = 'tg(x)';
        plotted_any = true;
    end

    hold off;

    if plotted_any
        title('Совмещённые графики');
        xlabel('X'); ylabel('Y');
        legend(legend_str);
        grid on;
    else
        title('Не выбрано ни одной функции');
    end
end