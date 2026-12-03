clearvars
fs = 2000;
T = 1/fs;
Bw = 250;
fL = 40000;
fU = fL+Bw;

t = 0:T:3;
x = chirp(t, fL, 3, fU);

figure(1);clf;
subplot(2, 1, 1);
plot(t, x);
title('Original signal');
xlabel('Time in seconds');
ylabel('Voltage');
Xfft = fft(x);
Xfft = Xfft/max(abs(Xfft));
subplot(2,1,2)
k = 1:length(Xfft);
plot(k*fs/length(Xfft), abs(Xfft));
axis([0 fs/2 0 1]);
title('Spectrum of resampled signal');
xlabel('frequency in Hz');
ylabel('magnitude');