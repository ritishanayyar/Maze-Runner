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