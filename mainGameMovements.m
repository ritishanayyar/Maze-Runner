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
%Main Game Loop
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
    
    pause(0.5); %  pause between moves
end