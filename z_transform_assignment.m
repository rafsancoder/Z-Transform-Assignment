
clear; clc; close all;

% Z-Transform and One-Sample Delay Assignment
% Create folder for saved figures
outputFolder = 'screenshots';

if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

%% Part 1: Original Signal and One-Sample Delay

x = [1 2 1];
n = 0:length(x)-1;

% Delay the signal by one sample
xDelayed = [0 x];
nDelayed = 0:length(xDelayed)-1;

% Display original and delayed signals
fig1 = figure;

subplot(2,1,1);
stem(n, x, 'filled');
title('Original Signal x[n]');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(nDelayed, xDelayed, 'filled');
title('One-Sample Delay x[n-1]');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

% Save Part 1 figure
exportgraphics(fig1, ...
    fullfile(outputFolder, 'part1_original_and_delayed.png'));

%% Part 2: System with One-Sample Delay

% y[n] = 0.5*x[n] + 0.5*x[n-1]
% H(z) = 0.5 + 0.5*z^(-1)

b = [0.5 0.5];
a = 1;

% Append zero to show final output sample
xPart2 = [x 0];
nPart2 = 0:length(xPart2)-1;

% Calculate output
yPart2 = filter(b, a, xPart2);

disp('Part 2 output samples:');
disp(yPart2);

% Plot input and output
fig2 = figure;

subplot(2,1,1);
stem(nPart2, xPart2, 'filled');
title('Part 2 Input Signal');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(nPart2, yPart2, 'filled');
title('Part 2 Output Signal');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

% Save Part 2 figure
exportgraphics(fig2, ...
    fullfile(outputFolder, 'part2_input_output.png'));

%% Part 3: Modified System

% H(z) = 0.8 + 0.2*z^(-1)
% Current input has greater influence

b = [0.8 0.2];
a = 1;

% Append zero to capture the final output
xPart3 = [x 0];
nPart3 = 0:length(xPart3)-1;

% Calculate modified output
yPart3 = filter(b, a, xPart3);

disp('Part 3 output samples:');
disp(yPart3);

% Plot modified system
fig3 = figure;

subplot(2,1,1);
stem(nPart3, xPart3, 'filled');
title('Part 3 Input Signal');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(nPart3, yPart3, 'filled');
title('Part 3 Modified Output Signal');
xlabel('Sample n');
ylabel('Amplitude');
grid on;

% Save Part 3 figure
exportgraphics(fig3, ...
    fullfile(outputFolder, 'part3_modified_filter.png'));

%% Verify Calculations

expectedPart2 = [0.5 1.5 1.5 0.5];
expectedPart3 = [0.8 1.8 1.2 0.2];

assert(all(abs(yPart2 - expectedPart2) < 1e-10), ...
    'Part 2 output does not match expected values.');

assert(all(abs(yPart3 - expectedPart3) < 1e-10), ...
    'Part 3 output does not match expected values.');

disp('All output calculations verified successfully.');

disp('Part 3 explanation:');
disp(['The current input x[n] has more influence ', ...
      'because its coefficient is 0.8, ', ...
      'while the previous input has coefficient 0.2.']);

disp('All three figures have been exported.');
