function varargout = task(varargin)

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @task_OpeningFcn, ...
                   'gui_OutputFcn',  @task_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

% --- Executes just before task is made visible.
function task_OpeningFcn(hObject, eventdata, handles, varargin)
handles.output = hObject;

handles.color_sin = 'r';
handles.color_cos = 'g';
handles.color_tg  = 'b';

guidata(hObject, handles);

% --- Outputs from this function are returned to the command line.
function varargout = task_OutputFcn(hObject, eventdata, handles) 
varargout{1} = handles.output;

% --- Executes on selection change in popup_func.
function popup_func_Callback(hObject, eventdata, handles)

% --- Executes during object creation, after setting all properties.
function popup_func_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

% --- Executes on button press in radio_single.
function radio_single_Callback(hObject, eventdata, handles)

% --- Executes on button press in check_sin.
function check_sin_Callback(hObject, eventdata, handles)
    colors_list = {'r','g','b','k','m'};
    handles.color_sin = colors_list{get(handles.popup_color, 'Value')};
    guidata(hObject, handles);
    update_plot(handles);

% --- Executes on button press in check_cos.
function check_cos_Callback(hObject, eventdata, handles)
    colors_list = {'r','g','b','k','m'};
    handles.color_cos = colors_list{get(handles.popup_color, 'Value')};
    guidata(hObject, handles);
    update_plot(handles);

% --- Executes on button press in check_tg.
function check_tg_Callback(hObject, eventdata, handles)
    colors_list = {'r','g','b','k','m'};
    handles.color_tg = colors_list{get(handles.popup_color, 'Value')};
    guidata(hObject, handles);
    update_plot(handles);


function edit_xmin_Callback(hObject, eventdata, handles)

% --- Executes during object creation, after setting all properties.
function edit_xmin_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function edit_step_Callback(hObject, eventdata, handles)

% --- Executes during object creation, after setting all properties.
function edit_step_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function edit_xmax_Callback(hObject, eventdata, handles)

% --- Executes during object creation, after setting all properties.
function edit_xmax_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

% --- Executes on selection change in popup_color.
function popup_color_Callback(hObject, eventdata, handles)

% --- Executes during object creation, after setting all properties.
function popup_color_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

% --- Executes on button press in btn_plot.
function btn_plot_Callback(hObject, eventdata, handles)
    xmin_str = get(handles.edit_xmin, 'String');
    step_str = get(handles.edit_step, 'String');
    xmax_str = get(handles.edit_xmax, 'String');
    
    xmin = str2num(xmin_str);
    step = str2num(step_str);
    xmax = str2num(xmax_str);
    
    if isempty(xmin) || isempty(step) || isempty(xmax) || step <= 0 || xmin >= xmax
        errordlg('Проверьте правильность ввода диапазона и шага!', 'Ошибка ввода');
        return;
    end
    
    x = xmin:step:xmax;
    
    axes(handles.axes1);
    cla reset;
    
    color_idx = get(handles.popup_color, 'Value');
    colors = {'r', 'g', 'b', 'k'};
    current_color = colors{color_idx};
    
    if get(handles.radio_single, 'Value') == 1
        func_idx = get(handles.popup_func, 'Value');
        hold on;
        switch func_idx
            case 1
                y = sin(x);
                plot(x, y, current_color, 'LineWidth', 1.5);
                title('График sin(x)');
            case 2
                y = cos(x);
                plot(x, y, current_color, 'LineWidth', 1.5);
                title('График cos(x)');
            case 3
                y = tan(x);
                y(abs(y) > 10) = NaN; 
                plot(x, y, current_color, 'LineWidth', 1.5);
                title('График tg(x)');
        end
        hold off;
        ylabel('Y'); xlabel('X');
        grid on;
        
    else
        hold on;
        legend_str = {};
        plotted_any = false;
        
        if get(handles.check_sin, 'Value') == 1
            plot(x, sin(x), current_color, 'LineWidth', 1.5);
            legend_str{end+1} = 'sin(x)';
            plotted_any = true;
        end
        
        if get(handles.check_cos, 'Value') == 1
            plot(x, cos(x), current_color, 'LineWidth', 1.5);
            legend_str{end+1} = 'cos(x)';
            plotted_any = true;
        end
        
        if get(handles.check_tg, 'Value') == 1
            y_tg = tan(x);
            y_tg(abs(y_tg) > 10) = NaN;
            plot(x, y_tg, current_color, 'LineWidth', 1.5);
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
