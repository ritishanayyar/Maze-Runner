load handel;  %got to know from matlab help centre that there are inbuilt sounds %https://www.mathworks.com/help/index.html  
sound(y, Fs*1.2); % Faster frequency for excitement
pause(2);
%Maze Making
figure1 = uifigure('Name', 'Maze Runner - Difficulty Selection'); %used ui figure to create buttons
% Ask the player to select difficulty
selection = uiconfirm(figure1, 'Please select your difficulty level.', 'Select Difficulty', ...
    'Options', {'Easy', 'Medium', 'Hard'}, ...
    'DefaultOption', 1, ...
    'CancelOption', 3); %searched up creating figures using uifigure function inspired by the project gallery and took help from formats in mathworks
load handel;    % Load the 'gong' sound
sound(y, Fs); % Play it
% using strcmp we will compare the chosen option with the various
% difficulty levels
if strcmp(selection, 'Easy')
    difficultyLevel = 1;
    fprintf("You selected EASY mode.\n");
elseif strcmp(selection, 'Medium')
    difficultyLevel = 2;
    fprintf("You selected MEDIUM mode.\n");
elseif strcmp(selection, 'Hard')
    difficultyLevel = 3;
    fprintf("You selected HARD mode.\n");
else
    fprintf("No valid selection made. Defaulting to EASY.\n");
    difficultyLevel = 1;
end
if difficultyLevel == 1       % Easy
    MovesRemaining = 80;          
elseif difficultyLevel == 2   % Medium
    MovesRemaining = 65;          
else                          % Hard
    MovesRemaining = 50;         
end
switch difficultyLevel %using switch statement to execute the chosen option
case 1
        maze=  [2 0 1 0; %using 2d arrays for creating mazes
                1 0 1 1;
                0 0 0 4;
                3 1 0 0];
        
    case 2
        maze=  [2 1 0 0 4;
                0 0 0 0 1;
                1 1 1 0 1;
                1 0 0 0 3;
                1 1 1 4 1];
        
     
    case 3
        maze=[ 1, 0, 3, 1, 0, 1;
               0, 1, 0, 1, 0, 0;
               4, 0, 0, 1, 0, 1;
               0, 0, 1, 0, 4, 1;
               1, 0, 1, 0, 1, 0;
               1, 0, 2, 1, 1, 0;];
        
    otherwise
        fprintf("Invalid level selected, Easy maze selected as default.\n");
        maze = [2 1 0;
                0 1 0;
                1 1 3];
end
fprintf("\nGenerating maze");
pause(2);
% Find start and end positions
[startRow, startCol] = find(maze == 2);
currentRow = startRow;
currentCol = startCol;
%game instructions and what to do
clc;
fprintf("\n MAZE RULES:\n");
fprintf("===========\n");
fprintf("Navigate from START  to the EXIT \n");
fprintf("Avoid WALLS - They damage you!\n");
fprintf("Collect POWERUPS - Restore health!\n\n");
pause(3);
fprintf("the green block will be your starting point\n");
fprintf("the yellow block will be the end point \n");
fprintf("the light yellow blocks are the powerups \n");
fprintf("the light blue blocks are the walls\n");
fprintf("the dark blue blocks will be your pathway \n");
pause(5);
clc();
fprintf("MOVEMENT CONTROLS:\n");
fprintf("press 1 to move up\n");
fprintf("press 2 to move down\n");
fprintf("press 3 to move left\n");
fprintf("press 4 to move right\n");
fprintf("!!Special Ability!!: Press 5 to use!");

fprintf("\nYour trial begins in...\n"); % showing countdown
for countdown = 3:-1:1
    fprintf("%d...\n", countdown);
[audio_data, fs] = audioread('sound3.mp3'); %playing a background audio
sound(audio_data, fs);
    pause(1);
end
clc;
% Initialize game variables
moves = 0;
powerupsCollected = 0;
wallsHit = 0;
gameOn=true;
specialUsed = false;
blockHit=false;
% Display initial maze
figure(1);
imagesc(maze); %imagesc displays the imaages converted in blocks taken from an array https://www.mathworks.com/help/index.html
title("current maze");
title(sprintf('\n Moves left: %d sec | Health: %d', MovesRemaining, health));