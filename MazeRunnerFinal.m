%Maze runner
clc;
clear;
%game title and intro
% Displaying the title using characters in maze runner
mazeRunner = {
    'M     M   AAAAA   ZZZZZ   EEEEE     RRRR    U   U   N   N   N   N   EEEEE  RRRR    ';
    'MM   MM  A     A     Z    E         R   R   U   U   NN  N   NN  N   E      R   R   ';
    'M M M M  AAAAAAA   Z     EEEE      RRRR    U   U   N N N   N N N   EEEE   RRRR    ';
    'M  M  M  A     A  Z      E         R  R    U   U   N  NN   N  NN   E      R  R    ';
    'M     M  A     A  ZZZZZ   EEEEE     R   R   UUUU   N   N   N   N   EEEEE  R   R   ';
};

% Background audio
[audio_data, fs] = audioread('sound1.mp3'); %searched up how to add music and background effects  
sound(audio_data, fs); %got the information from Mathworks help %https://www.mathworks.com/help/index.html
% Animated title display using loop
for i = 1:length(mazeRunner)
    fprintf('%s\n', mazeRunner{i});
    pause(0.3);  %animation
end
pause(2);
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

%character Selection
fprintf("\nCHOOSE YOUR CHARACTER:\n");
fprintf("====================\n");
fprintf("Your choice will determine your fate in the maze!\n\n");
fprintf("1. Princess (Royal and elegant)\n");
fprintf("2. Knight (Strong but Slow)\n");
fprintf("3. Wizard (Smart but Fragile)\n");
fprintf("4. Shadow (Fast but Vulnerable)\n");
fprintf("5. Elf (Tough but Small)\n");

while true
    characterNumber = input("enter the number of your character (1-5): \n");
switch characterNumber
    case 1
        character='Princess';
        speed = 5;    % Princess speed
        health = 100; % Princess health
        %to show the image of princess
        imshow('princess.png'); 
        fprintf("\nYou chose the Princess, Bold and Royal!\n");
        fprintf('Speed: %d | Health: %d\n', speed, health);
        break;
    case 2
        character = 'Knight';
        speed = 7;    % Knight speed
        health = 120; % Knight health
        %to show the image of the knight
        imshow("knight.png");
        fprintf('\nYou chose the Knight, a fearless protector with a heart of steel! ⚔️\n');
        fprintf('Speed: %d | Health: %d\n', speed, health);
        break;
    case 3
        character = 'Wizard';
        speed = 6;    % Wizard speed
        health = 80;  % Wizard health
        %to show the image of the wizard
        imshow("wizard.png");
        fprintf('\nYou chose the Wizard, magical and powerful!\n');
        fprintf('Speed: %d | Health: %d\n', speed, health);
        break;
    case 4
        character='Shadow';
        speed=8; %shadow speed
        health=100;%shadow health
        %to show the image of the shadow
        imshow('shadow.png');
        fprintf('you chose the shadow, deceptive and speedy!\n');
        fprintf('Speed: %d | Health : %d \n', speed,health);
        break;
    case 5
        character= 'Elf';
        speed=5; %elf speed
        health=130;%elf health
        %to show the image of the elf
        imshow('elf.png');
        fprintf('you chose the elf,small yet clever ! \n');
        fprintf(' speed: %d | Health : %d \n', speed,health);
        break;
    otherwise %in case user chooses some number other than 1-5
        fprintf("\nInvalid choice. Please select a valid number (1-5).\n");
    end
end
% Play a sound
[audio_data, fs] = audioread('sound2.mp3');
sound(audio_data, fs);
pause(3);
clc();
fprintf("==============================\n");
fprintf("The maze recognizes to your courage...\n\n");
healthBoost=10;
% Apply health boost for an extra headstart
health = health + healthBoost;
fprintf("\n+%d health bonus for your bravery to enter this world of maze!\n", healthBoost);
fprintf("Starting health: %d\n", health);
%Selecting Difficulty level
% Play difficulty sound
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
%Main Game Loop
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

while gameOn && health > 0 && MovesRemaining > 0
    % Display status
    clc();
    fprintf("====================\n");
    fprintf("Position: [%d, %d]\n", currentRow, currentCol);%current position player is at
    fprintf("Health: %d\n", health); %remaining health
    fprintf("moves Remaining: %d \n", MovesRemaining);%remaining movess
    fprintf("Moves: %d\n", moves); %moves played
    fprintf("Walls hit: %d\n\n", wallsHit); %number of walls hit
    fprintf("====================\n");
    
    % Get player move
    validMove = false;
    while ~validMove
        fprintf("Choose your move :\n");
        fprintf("1-4: Move\n 5: Special Ability\n 0: Quit\n");
        move = input("Your choice: ");
        
        if any(move >=0 & move<= 5) %the game loop works as long as validMove is true and this is the condition for it
            validMove = true;
        else
            fprintf("Invalid move! Try again.\n");
        end
    end
    
    % Handling quit command
    if move == 0
        gameOn = false;
        fprintf("\nYou abandon the maze...\n");
        [audio_data, fs] = audioread('sound5.wav'); %playing a background audio
         sound(audio_data, fs);
        break;
    end
    % Handling special ability
    if move == 5
        if ~specialUsed
            specialUsed = true;
       switch character %determining different special abilities for different characterd
            case 'Princess'
                health = health + 20; % Instant heal
                fprintf('Princess healed 20 health!\n');
                
            case 'Knight'
                fprintf('Knight does not take next wall damage!\n');
                blockHit = true;
                
            case 'Wizard'
                fprintf('Wizard reveals the exit!\n');
                [exitRow, exitCol] = find(maze == 3);
                fprintf('Exit is at row %d, column %d\n', exitRow, exitCol);
                
            case 'Shadow'
                fprintf('Shadow moves through 1 wall!\n');
                if currentRow > 1 && maze(currentRow-1, currentCol) == 1
                        currentRow = currentRow - 1;
                elseif currentRow < size(maze,1) && maze(currentRow+1, currentCol) == 1
                        currentRow = currentRow + 1;
                elseif currentCol > 1 && maze(currentRow, currentCol-1) == 1
                        currentCol = currentCol - 1;
                elseif currentCol < size(maze,2) && maze(currentRow, currentCol+1) == 1
                        currentCol = currentCol + 1;
                end
                
            case 'Elf'
                fprintf('Elf finds a healing potion!\n');
                health = health + 15;
       end
       pause(2);
       else
            fprintf("You already used your special ability!\n");
            pause(2);
            continue; % Skip the rest of the loop and ask for the next move
        end
    end

% specifying the blochkhit ability and damage by wall
if maze(currentRow,currentCol) == 1 % Hit wall
    if blockHit
        fprintf('Blocked the wall damage!\n');
        blockHit = false;
    else
        health = health - 15; % Normal damage
    end
end
    % Processing player movements
    oldRow = currentRow;
    oldCol = currentCol;
    
    switch move
        case 1 % move up
            currentRow = currentRow - 1; %using operations on rows and columns to update position
            fprintf("\nMoving upward...\n");
        case 2 % move down
            currentRow = currentRow + 1;
            fprintf("\nMoving downward...\n");
        case 3 % move left 
            currentCol = currentCol - 1;
            fprintf("\nMoving left...\n");
        case 4 % move right
            currentCol = currentCol + 1;
            fprintf("\nMoving right...\n");
    end
    moves = moves + 1;
    MovesRemaining = MovesRemaining - 1;
    
    % if boundary is hit
    if currentRow < 1 || currentRow > size(maze,1) || currentCol < 1 || currentCol > size(maze,2)
        fprintf("╔══════════════════════════╗\n");
        fprintf("║   You hit the boundary!  ║\n");
        fprintf("║        -10 Health        ║\n");
        fprintf("╚══════════════════════════╝\n");
        pause(2);
        health = health - 10; %updating health and positions
        currentRow = oldRow;
        currentCol = oldCol;
    % Check the walls
    elseif maze(currentRow, currentCol) == 1
        fprintf("╔══════════════════════════╗\n");
        fprintf("║    You crashed into a    ║\n");
        fprintf("║         wall!            ║\n");
        fprintf("║        -15 Health        ║\n");
        fprintf("╚══════════════════════════╝\n\n");
        pause(2);
        health = health - 15;
        currentRow = oldRow;
        currentCol = oldCol;
    % Check powerups
    elseif maze(currentRow, currentCol) == 4
        fprintf("╔══════════════════════════╗\n");
        fprintf("║   POWERUP COLLECTED!     ║\n");
        fprintf("║      +20 Health          ║\n");
        fprintf("╚══════════════════════════╝\n\n");
        pause(2);
        health = health + 20;
        maze(currentRow, currentCol) = 0;
    % Check if reached exit
    elseif maze(currentRow, currentCol) == 3
        fprintf("╔══════════════════════════╗\n");
        fprintf("║   YOU ESCAPED THE MAZE!  ║\n");
        fprintf("║      CONGRATULATIONS!    ║\n");
        fprintf("╚══════════════════════════╝\n\n");
        [audio_data, fs] = audioread('sound4.wav');
        sound(audio_data,fs);
        pause(2);
        break;
    else
        fprintf("You moved safely.\n\n");
        pause(2);%if the path is clear and maze(currentRow,currentCol)==4
    end
    
    % Update the maze image
    figure(2);
    imagesc(maze);
    hold on;
    plot(currentCol, currentRow, 'ro'); %https://au.mathworks.com/matlabcentral/answers/38203-plot-with-dot-and-different-colors#answer_448115
    hold off;
    title(sprintf('\nmoves: %d sec | Health: %d',MovesRemaining, health));
    
    if health <= 0
        fprintf('\nGAME OVER - Your health has run out!\n');
        [audio_data, fs] = audioread('sound5.wav');
        sound(audio_data,fs);

    % Check for game over conditions
    elseif MovesRemaining <= 0
        fprintf('\nGAME OVER - Your moves have run out!\n');
        load train;
        sound(y, Fs);
    end
    
    pause(0.5); % Brief pause between moves
end
%Boss level
if health > 0 && MovesRemaining > 0 % If player has won the previous maze
    [audio_data, fs] = audioread('sound3.mp3');
    sound(audio_data,fs);
    fprintf('\nMaze Is Shaking...\n');
    pause(2);
    fprintf('A deep voice echoes:\n');
    pause(1);
    fprintf('"You have proven yourself worthy...\n');
    pause(1);
    fprintf('But now face the TRUE MAZE!"\n\n');
    pause(2);
    figure2 = uifigure('Name', 'Maze Runner- Boss level');
% Ask the player if they want to play this level through a figure
answer = uiconfirm(figure2, 'Are you ready to become legendary and play this level?', 'Select the answer', ...
    'Options', {'Yes','no I got scared'}, ...
    'DefaultOption', 1, ...
    'CancelOption', 2);

if strcmp(answer, 'Yes') %comparing the answer by user
    % Boss Level Setup
    clc;
    fprintf('\nPREPARE FOR THE BOSS LEVEL!\n');
    fprintf('==========================\n');
    pause(1);
    fprintf('\nRules of the Boss Level:\n');
    fprintf('- moves: 20 \n');
    fprintf('- Starting health: what remains from the previous challenge\n');
    fprintf('- No special ability to defend you\n'); %to make the level actually tough
    fprintf('- Walls deal DOUBLE damage\n');
    fprintf('- The maze CHANGES as you play!\n\n');
    pause(4);
    
    % Boss Level Maze
    bossMaze = [1 0 1 1 1 1 1 1;
                1 2 0 0 1 0 0 1;
                1 0 1 0 1 0 1 1;
                1 0 0 0 0 0 0 1;
                1 0 1 1 1 1 1 1;
                1 0 0 0 0 0 0 1;
                0 1 1 1 1 1 3 0];
    
    % initializing variables
    MovesRemaining = 20;
    [currentRow, currentCol] = find(bossMaze == 2);
    bossLevelOn = true;
    mazeChanges = 0;
    wallsHit = 0;
    
    % Display boss maze
    figure(3);
    imagesc(bossMaze);
    title(sprintf('BOSS LEVEL\nMoves left: %d | Health: %d', MovesRemaining, health));
    
    % Boss Level Game Loop
    while bossLevelOn && health > 0 && MovesRemaining > 0
        clc;
        fprintf("\nBOSS LEVEL - MOVES: %d - HEALTH: %d\n", MovesRemaining, health);
        fprintf("====================\n");
        fprintf("Position: [%d, %d]\n", currentRow, currentCol);
        fprintf("Walls hit: %d\n\n", wallsHit);
        fprintf("====================\n");
        
        %ask player to move
        validMove = false;
        while ~validMove
            fprintf("Choose action:\n");
            fprintf("1-4: Move\n");
            fprintf("0:quit\n");
            move = input("Your choice: ");
            
            if any(move >= 0 & move <= 4)
                validMove = true;
            else
                fprintf("Invalid move! Try again.\n");
            end
        end
        
        % Handle quit command
        if move == 0
            gameOn = false;
            fprintf("\nYou abandon the maze...\n");
            break;
        end
        
        % Process movement
        oldRow = currentRow;
        oldCol = currentCol;
        
        switch move
            case 1 %move up
                currentRow = currentRow - 1;
                fprintf("\nMoving upward...\n");
            case 2 % move down
                currentRow = currentRow + 1;
                fprintf("\nMoving downward...\n");
            case 3 % move left
                currentCol = currentCol - 1;
                fprintf("\nMoving left...\n");
            case 4 % move right
                currentCol = currentCol + 1;
                fprintf("\nMoving right...\n");
        end
        pause(2);
        
        MovesRemaining = MovesRemaining - 1;
        
        % checking boundary
        if currentRow < 1 || currentRow > size(bossMaze,1) || currentCol < 1 || currentCol > size(bossMaze,2)
            fprintf("╔══════════════════════════╗\n");
            fprintf("║   You hit the boundary!  ║\n");
            fprintf("║        -15 Health        ║\n");
            fprintf("╚══════════════════════════╝\n");
            health = health - 20;%crashed into boundary
            currentRow = oldRow;
            currentCol = oldCol;
            pause(2);
            
        % Checking walls
        elseif bossMaze(currentRow, currentCol) == 1
            fprintf("╔══════════════════════════╗\n");
            fprintf("║    You crashed into a    ║\n");
            fprintf("║         wall!            ║\n");
            fprintf("║        -25 Health        ║\n"); %more damage than the previous maze
            fprintf("╚══════════════════════════╝\n\n");
            health = health - 25;
            wallsHit = wallsHit + 1; %updating the variable
            currentRow = oldRow;
            currentCol = oldCol;
            pause(2);
            
        % Checking exit
        elseif bossMaze(currentRow, currentCol) == 3
            fprintf("╔══════════════════════════╗\n"); %displaying the winning message
            fprintf("║   YOU CONQUERED THE BOSS!║\n");
            fprintf("║      CONGRATULATIONS!    ║\n");
            fprintf("╚══════════════════════════╝\n\n");
            pause(2);
            fprintf("YOU TRULY ARE A MAZE RUNNER");
            pause(2);
            break;
        else
            fprintf("You moved safely"); 
            pause(2);
        end
        figure(4);
        imagesc(bossMaze);
        hold on;
        plot(currentCol, currentRow, 'ro');
        hold off;
        title(sprintf('\nmoves: %d sec | Health: %d',MovesRemaining, health));
        
        % Random maze changes
        if rand() > 0.5 && mazeChanges < 3 %if a random number is greater than 0.5 the maze will change
            fprintf("\nThe maze shifts around you!\n");
            bossMaze(randi(size(bossMaze,1)), randi(size(bossMaze,2))) = randi([0 1]); %if rand>0.5 one of the 0 or 1 will change in the maze
            mazeChanges = mazeChanges + 1;
            imagesc(bossMaze);
            hold on;
            plot(currentCol, currentRow, 'ro');
            hold off;
            title(sprintf('BOSS LEVEL\nMoves left: %d | Health: %d', MovesRemaining, health));
            pause(1);
        end
    
    % Boss Level endings
    clc();
    if health <= 0
        fprintf('\nThe Boss Maze has defeated you!\n');
        [audio_data,fs]=audioread("sound5.wav");
        sound(audio_data,fs);
    elseif MovesRemaining <= 0
        fprintf('\nMoves ran out in the Boss Maze!\n');
        [audio_data,fs]=audioread("sound5.wav");
        sound(audio_data,fs);
    end
    end
else
    fprintf('\nYou leave the maze, your legend incomplete...\n');
end
%ending the game
pause(4);
clc();
fprintf('\n\nMAZE RUNNER JOURNEY ENDS HERE\n');
fprintf('=======================\n');
pause(2);
fprintf('Character: %s\n', character);
fprintf('Final Health: %d\n', health);
fprintf('Total Moves: %d\n', moves);
fprintf('Powerups Collected: %d\n', powerupsCollected);
fprintf('Walls Hit: %d\n\n', wallsHit);
pause(1);
clc();
fprintf('Thank you for playing MAZE RUNNER!\n');
end