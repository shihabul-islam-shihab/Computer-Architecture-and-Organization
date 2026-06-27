function lab04_interrupt()
    clear;      % clear workspace variables
    close all;  % close all figure windows
    clc;        % clear command window

    led = 0; 
    counter = 0; 
    tStart = tic; 

    % --- Setup LED figure ---
    figure('Name','LED Simulation','NumberTitle','off');
    h = rectangle('Position',[0 0 1 1],'Curvature',[1 1], ...
                  'FaceColor','w'); % start as OFF (red)
    axis equal off;
    title('LED Status');

    while toc(tStart) < 2
        counter = counter + 1;

        if toc(tStart) > 1 && led == 0
            % ISR: turn LED ON
            disp('[ISR] LED ON');
            set(h,'FaceColor','g'); % LED green
            drawnow;
            pause(0.1);

            % ISR: turn LED OFF
            disp('[ISR] LED OFF');
            set(h,'FaceColor','w'); % LED red
            drawnow;
            led = 1;
        end

        pause(0.05);
    end

    disp(['Done. counter=', num2str(counter)]);
end
