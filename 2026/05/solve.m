text = fileread(fullfile(fileparts(mfilename('fullpath')), 'input'));
buttons = regexp(text, '\[([^\]]+)\]', 'tokens');
buttons = [buttons{:}];

fprintf('P1: %d\n', sum(reachable(buttons, 3, Inf)));
fprintf('P2: %d\n', sum(reachable(buttons, Inf, 9999)));

function seen = reachable(buttons, maxPresses, maxValue)
    seen = 0;
    frontier = 0;
    presses = 0;
    while ~isempty(frontier) && presses < maxPresses
        next = [];
        for v = frontier
            for b = buttons
                n = press(b{1}, v);
                if n <= maxValue
                    next(end + 1) = n;
                end
            end
        end
        frontier = setdiff(next, seen);
        seen = union(seen, frontier);
        presses = presses + 1;
    end
end

function v = press(button, v)
    shown = sprintf('%d', v);
    swap = strsplit(button, '->');
    if strcmp(button, 'bksp')
        v = str2double(['0' shown(1:end - 1)]);
    elseif strcmp(button, 'oct')
        v = str2double(dec2base(v, 8));
    elseif button(1) == '*'
        v = v * str2double(button(2:end));
    elseif button(1) == '/'
        v = floor(v / str2double(button(2:end)));
    elseif numel(swap) == 2
        v = str2double(strrep(shown, swap{1}, swap{2}));
    elseif v == 0
        v = str2double(button);
    else
        v = str2double([shown button]);
    end
end
