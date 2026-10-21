% 6th order elliptic analog lowpass filter 
% madx 5 db of ripple in pass and stop of 90db 
%fc = 20hz

filter_order = 6;
fc = 20;
Rpass= 5;
Rstop = 90;
fs = 500;
fp=20;

[z,p,k] = ellip(filter_order,Rpass,Rstop,2*pi*fc,"s"); % z p k represent the filters zeros poles and gain 

% plot magnitude response and cutoff freq for analog
%zp2tf is zero pole to transfer fxn conversion 
[num,den] = zp2tf(z,p,k);
[h,w] = freqs(num,den,1024);
gcf = figure;
plot(w/(2*pi),mag2db(abs(h)), 'DisplayName', "Analog elliptic mag response")
hold on 
% plotting the fc
xline(fc, 'Color', "r", 'DisplayName', "Cutoff frequency")
xlabel("Frequency (Hz)")
ylabel("Magnitude (dB)")
grid;
legend;
xlim([0 250])
title("Analog Filter")
hold off
saveas(gcf, "Analog_mag_midterm.png")

% plot magnitude response and cutoff freq for discrete time filter
[zd,pd,kd] = bilinear(z,p,k, fs,fp);

[hd,fd] = freqz(zp2sos(zd,pd,kd),[],fs); % zero pole gain to second-order sections followed by finding magresp
gcf = figure;
plot(fd, mag2db(abs(hd)), 'DisplayName', "Discrete time elliptic mag response")
hold on
xline(fc, 'Color', "r", 'DisplayName', "Cutoff frequency")
xlabel("Frequency (Hz)")
ylabel("Magnitude (dB)")
grid;
legend;
xlim([0 250])
title("Discrete Time Filter")
hold off
saveas(gcf, "DiscreteT_mag_midterm.png")


