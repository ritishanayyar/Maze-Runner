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