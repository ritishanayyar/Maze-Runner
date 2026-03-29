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
