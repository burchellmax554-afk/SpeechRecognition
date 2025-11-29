%% ===============================================================
%   Speech Recognition via Cross-Correlation
%   MATLAB Project - Max Burchell 
%   Description:
%   - Load template audio words
%   - Take a live audio recording as test word
%   - Normalize audio
%   - Compute cross-correlation with each template
%   - Identify spoken word using maximum correlation peak
% ===============================================================

clear; clc; close all;

%% ---------------------------------------------------------------
%  Parameters
% ---------------------------------------------------------------
Fs = 44100;                 % Sampling frequency 44.1 kHz
N  = 5;                     % Number of template words

% Template audio files
templateSignals = {'temp1.wav', 'temp2.wav', 'temp3.wav', 'temp4.wav', 'temp5.wav'};

% Words corresponding to each template
templateWords   = {'burger', 'fries', 'pizza', 'soda', 'taco'};

% Array to store correlation peaks
ri = zeros(1, N);

%% ---------------------------------------------------------------
%  Record test word
% ---------------------------------------------------------------
myrecObj = audiorecorder(Fs, 16, 1);
disp('Start speaking...');
recordblocking(myrecObj, 2);        % record 2 seconds
disp('End of Recording.');

xin = getaudiodata(myrecObj);       % raw audio
xin = xin ./ max(abs(xin));         % normalize
audiowrite('test.wav', xin, Fs);    % save for debugging

% Load back clean audio
[y, ~] = audioread('test.wav');
sound(y, Fs);                        % playback recorded signal

%% ---------------------------------------------------------------
%  Cross-correlate test signal with each template
% ---------------------------------------------------------------
for i = 1:N
    
    % Load template i
    [temp, ~] = audioread(templateSignals{i});
    temp = temp ./ max(abs(temp));      % normalize template
    
    % Match lengths (lab requirement)
    Ns = min(length(y), length(temp));
    y_trim   = y(1:Ns);
    temp_trim = temp(1:Ns);
    
    % Cross-correlation (normalized)
    ri_full = xcorr(y_trim, temp_trim, 'normalized');
    
    % Store peak value
    ri(i) = max(abs(ri_full));
end

%% ---------------------------------------------------------------
%  Identify spoken word
% ---------------------------------------------------------------
[maximum, index] = max(ri);     % highest correlation
wordout = templateWords{index}; % recognized word

fprintf('\n================================================\n');
fprintf('   You said the following: %s\n', wordout);
fprintf('   Maximum correlation value: %.4f\n', maximum);
fprintf('================================================\n');