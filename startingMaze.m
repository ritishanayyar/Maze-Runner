% About maze runner
%displaying some messages to create interest
%took some help from chatgpt to create some interesting sentences
clc;
fprintf(" -----------------------------------------------------------------\n");
fprintf(" WELCOME TO MAZE RUNNER: THE MAZE OF DOOM\n");
fprintf(" -----------------------------------------------------------------\n");
pause(1);
fprintf('\n An adventure awaits you in the twisting corridors...\n');
pause(1); %pause creates a time to show the next line
fprintf('Ancient texts speak of a maze that consumes the unwary...\n');
pause(1);
fprintf('Many have entered, few have returned...\n\n');
pause(2);
fprintf("Legends tell there is a final challenge - the BOSS LEVEL...\n");
pause(2);
fprintf("But first, you must prove yourself worthy...\n\n");
pause(2);
fig = uifigure('Name', 'Maze Runner'); %using ui figure to show buttons as options
selected = uiconfirm(fig, 'Please press enter to continue', 'Press continue', ...
    'Options', {'Continue','START IT FAST'}, ...
    'DefaultOption', 1, ...
    'CancelOption', 2); %took help from mathworks help centre to figure out using figureui %https://www.mathworks.com/help/index.html
pause(0.5);
clc();