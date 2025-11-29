%% ===============================================================
%   Template Recorder for Speech Recognition Project
%   Records 5 words and saves them as template WAV files.
%   Max Burchell 
% ===============================================================

clear; clc; close all;

%% ---------------------------------------------------------------
%  Parameters
% ---------------------------------------------------------------
Fs = 44100;                % sampling frequency
N  = 5;                    % number of template words

% Words to record (same order as main script)
templateWords = {'burger', 'fries', 'pizza', 'soda', 'taco'};

% Filenames for saving
templateSignals = {'temp1.wav','temp2.wav','temp3.wav','temp4.wav','temp5.wav'};

%% ---------------------------------------------------------------
%  Create audio recorder
% ---------------------------------------------------------------
recObj = audiorecorder(Fs, 16, 1);

fprintf('\n===============================================\n')
fprintf('   Template Recording Tool\n');
fprintf('   You will record 5 words:\n');
fprintf('   %s\n', strjoin(templateWords, ', '));
fprintf('===============================================\n\n');

%% ---------------------------------------------------------------
%  Loop through all template words
% ---------------------------------------------------------------
for i = 1:N

    fprintf('Get ready to say: ** %s **\n', templateWords{i});
    pause(1.0);

    fprintf('Start speaking...\n');
    recordblocking(recObj, 2);         % record 2 seconds
    fprintf('End of recording.\n');

    % Retrieve audio
    x = getaudiodata(recObj);

    % Normalize
    x = x ./ max(abs(x));

    % Save to WAV
    audiowrite(templateSignals{i}, x, Fs);

    fprintf('Saved template %d as %s\n\n', i, templateSignals{i});
    pause(0.5);
end

fprintf('===============================================\n');
fprintf('   All template recordings completed.\n');
fprintf('   Files saved in working directory.\n');
fprintf('===============================================\n');
