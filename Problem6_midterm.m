clearvars

Fpass = 4500;
Fstop =6000;
Rpass = 0.01;
Rstop = 0.03;
Rpass_db = -20*log10(1-Rpass);
Rstop_db = -20*log10(Rstop);

fs = 44100;
nyquist =  fs/2;

% butterworth
% find lowest butterworth order
[N, fc] = buttord(Fpass/nyquist, Fstop/nyquist, Rpass_db, Rstop_db);
[b, a] = butter(N, fc, "low");
[H, f] = freqz(b, a, 1024, fs);
gcf = figure;
ax1 = subplot(3, 1, 1);
plot(f, abs(H), 'DisplayName', sprintf('butterworth order=%d', N));
hold on
axis([0 fs/2 0 1.2]);

% chebychev 1
[N, Wp] = cheb1ord(Fpass/nyquist, Fstop/nyquist, Rpass_db, Rstop_db);
[b, a] = cheby1(N,Rpass_db,Wp);
%[num,den] = zp2tf(z,p,k);     % Convert to transfer function form
%[H, f] = freqs(num,den);

[H, f] = freqz(b, a, 1024, fs);
plot(f, abs(H), 'DisplayName', sprintf('chebychev 1 order=%d', N));

%chebychev 2
[N, Ws] = cheb2ord(Fpass/nyquist, Fstop/nyquist, Rpass_db, Rstop_db);
[b, a] = cheby2(N, Rstop_db, Ws);
[H, f] = freqz(b, a, 1024, fs);
plot(f, abs(H), 'DisplayName', sprintf('chebychev inv order=%d', N));

% elliptic
[N, fc] = ellipord(Fpass/nyquist, Fstop/nyquist, Rpass_db, Rstop_db);
[b, a] = ellip(N, Rpass_db, Rstop_db, fc);
[H, f] = freqz(b, a, 1024, fs);
plot(f, abs(H), 'DisplayName', sprintf('elliptic order=%d', N));

%xline(Fpass, 'color', "r", 'DisplayName', 'passband stop 4500Hz')
%xline(Fstop, 'color', "x",'DisplayName', 'stopband 6000Hz')
%legend;
xlim(ax1, [0, Fpass])
title(ax1, 'pass band')
ylim(ax1, [0.95, 1.05])
% getting the various blowups 

ax2 = subplot(3, 1, 2);
copyobj(allchild(ax1), ax2);
title(ax2, 'transisiton band')
xlim(ax2, [Fpass, Fstop])
legend;

ax2 = subplot(3, 1, 3);
copyobj(allchild(ax1), ax2);
title(ax2, 'stop band')
xlim(ax2, [Fstop, nyquist])

hold off
saveas(gcf, 'Problem6_midterm.png')
