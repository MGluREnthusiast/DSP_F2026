clearvars

fs = 1000;
nyquist = fs/2
fpass = 150;
Rpass = 0.03;
RpDB = -20*log10(1-Rpass);
fstop = 200;
Rstop = 0.03;
RsDB = -20*log10(Rstop);
%Parks-McClellan requiremnets 
F = ([0 .3 .4 1]);
M = ([1 1 0 0]);
N = 28;
num = firpm(N, F, M);
den = 1;

% find lowest order for elliptic filter
[n, Wn] = ellipord(fpass/nyquist, fstop/nyquist, RpDB, RsDB);
[b a] = ellip(n,RpDB, RsDB, Wn);




[H_park, f] = freqz(num, den, 1024, fs);
%fprintf(1, ['Parks McClellan order is ' num2str(N) '\n']);
gcf = figure;
subplot(2, 1, 1)
plot(f, abs(H_park), 'b', 'DisplayName', 'Parks McClellan');
hold on
[H_elip, f] = freqz(b, a, 1024, fs);
plot(f, abs(H_elip), 'r', 'DisplayName', 'Elliptic');

axis([0 fs/2 0 1.2]);
%title('Parks McClellan FIR filter');
xlabel('frequency in Hz');
ylabel('gain');
legend


subplot(2, 1, 2);
plot(f, unwrap(angle(H_park))*180/pi, 'b');
hold on 
plot(f, unwrap(angle(H_elip))*180/pi, 'r');
title('Phase');
xlabel('frequency in Hz');
ylabel('phase in degrees');

saveas (gcf, "Problem_7_midterm.png")

% Blowups of Pass Band and Stop Band
gcf = figure;
subplot(3, 1, 1);
plot(f, abs(H_park), 'b');
hold on 
plot(f, abs(H_elip), 'r');
axis([0 fpass 1-Rpass 1+Rpass]);
title('Pass band');
xlabel('frequency in Hz');
ylabel('gain');
subplot(3, 1, 2);
plot(f, abs(H_park), 'b');
hold on 
plot(f, abs(H_elip), 'r');
axis([fpass fstop 0 1+Rpass]);
title('Transistion band');
xlabel('frequency in Hz');
subplot(3, 1, 3);
plot(f, abs(H_park), 'b');
hold on 
plot(f, abs(H_elip), 'r');
axis([fstop fs/2 0 Rstop]);
title('Stop band');
xlabel('frequency in Hz');
ylabel('gain');

saveas(gcf, "problem_7_midterm_blowup.png")


% OPTIONAL:  Use linearSystemAnalyzer (requires Control Systems Toolbox
% Ts = 1/fs; % sampling period
% sys_disc = tf(num, den, Ts,'Variable','z^-1');  % discrete time transfer function
% linearSystemAnalyzer('impulse', sys_disc);