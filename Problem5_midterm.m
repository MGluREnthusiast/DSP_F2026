clearvars

fs = 44000;
Fpass = 8000;        % Passband edge frequency (Hz)
Fstop = 10000;        % Stopband edge frequency (Hz)
Rpass = 0.01;          % Passband ripple (dB)
Rstop = 0.02;         % Stopband attenuation (dB)

%
fc = Fpass + (Fstop-Fpass)/2;
eps = min(Rpass, Rstop);
A = -20*log10(eps);
Ka = (A - 7.95)/14.36;
alpha = 0.1102*(A - 8.7);
L = ceil(1 + Ka*fs/(Fstop - Fpass));
%alpha = 3.4493;
%L=52; % pg 719 
low_pass_kaiser = fir1(L-1, fc/(fs/2), kaiser(L, alpha));
[H_kai f_kai] = freqz(low_pass_kaiser, 1, 1024, fs);
gcf = figure;
ax1 = subplot(2, 1, 1);
plot(f_kai, abs(H_kai))
hold on
title(ax1, "kaiser Filter")
ylim(ax1, [-0.05, 1.05]) 


%Parks-McClelland
F = ([Fpass Fstop]);
M = ([1 0]);
Dev = [Rpass Rstop];
[N F A W] = firpmord(F, M, Dev, fs);
disp(N);
N = 40;
num_pm = firpm(N, F, A, W);
[H_park f_park] = freqz(num_pm, 1, 1024, fs);
ax2 = subplot(2, 1, 2);
plot(f_park, abs(H_park))
title(ax2, "Parks mccle Filter")
ylim(ax2, [-0.05, 1.05])

hold off
saveas(gcf, "Problem_5_midterm.png")

gcf = figure;
subplot(2, 1, 1)
phase_kai = angle(H_kai);
phase_kai_deg = phase_kai * 180 / pi;
phase_park = angle(H_park);
phase_park_deg = phase_park * 180 / pi;
plot(f_kai, phase_kai_deg)
hold on
title("phase deg Kaiser")
subplot(2, 1, 2)
plot(f_kai, phase_park_deg)
title("phase deg parks mcle")
hold off
saveas(gcf, "Problem_5_midterm_phase.png")