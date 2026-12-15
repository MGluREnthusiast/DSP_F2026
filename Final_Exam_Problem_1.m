clearvars


% Define parameters
T = 10 * (1 / 100); % Duration for 10 periods of 100 Hz
fs = 1000; % Sample rate in Hz
t = 0:1/fs:T-1/fs;
% Generate triangular waveform
x = sawtooth(2 * pi * 100 * t, 0.5);
x=(x-1)/2;

% Create the PWM signal in an matrix which has N2 rows x N columns
% where each column represents one sample of the signal.
% Here each column has v ones and N2-v zeros where v is the
% value of the signal at the sample
N1 = max (size(x));
b = 7; N2 = 2^b; %bits of resolution
PWMOut = zeros(N2, N1);
for i=1:size(PWMOut,2)
    v = abs(fix(x(i)*N2));
    s = [-ones(1, v) zeros(1, N2 - v)];
    PWMOut(:, i) = s';
end
%Change PWMOut which is N2 x N to a column matrix that is
% (N2*N) x 1.
PWMPlot = PWMOut(:);
Ts = (1/fs)/N2;
t1 = 0:1/(length(PWMPlot)*10):0.1-(1/(length(PWMPlot)*10));
%t1=0:Ts:(N1*T)-Ts; % time for our PWM plot
%t1 = 0:1/fs:T-1/fs;
% Plot the waveform
figure;
plot(t1, PWMPlot);
grid on;
hold on;
plot(t, x, 'LineWidth', 3);
title('100 Hz Triangular Waveform');
xlabel('Time (s)');
ylabel('Amplitude');

