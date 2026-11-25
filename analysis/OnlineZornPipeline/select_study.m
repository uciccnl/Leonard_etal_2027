%select study and report selection 

function selected_study = select_study()
    fig = uifigure('Name', 'Choose Study Type', 'Position', [100 100 300 200]);
    selected_study = '';  % Initialize output

    % Store selected study in app data
    setappdata(fig, 'selected_study', '');

    uilabel(fig, ...
        'Text', 'Select the study version to clean:', ...
        'Position', [50 140 200 30], ...
        'FontSize', 14);

    uibutton(fig, 'Text', 'WebZorn', ...
        'Position', [50 90 200 30], ...
        'ButtonPushedFcn', @(btn,event)button_callback('WebZorn', fig));

    uibutton(fig, 'Text', 'MRI_Study', ...
        'Position', [50 50 200 30], ...
        'ButtonPushedFcn', @(btn,event)button_callback('MRI_Study', fig));

    uiwait(fig);  % Wait until user closes or makes a selection

    % Get the selection
    if isvalid(fig)
        selected_study = getappdata(fig, 'selected_study');
        delete(fig);  % Clean up the figure
    end
end

function button_callback(study_name, fig)
    setappdata(fig, 'selected_study', study_name);
    uiresume(fig);  % Resume the function execution
end
