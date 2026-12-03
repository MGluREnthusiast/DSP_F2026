fs = 10000;
T = 1/fs;
t= 0:T:1-T;
f1 = 1000;
f2 = 3000;
Signal = sin(2*pi*f1*t) + sin(2*pi*f2*t);

figure;
plot(Signal(1:50))
ylabel("magnitude")
title("original signal")

ds_Signal = downsample(Signal, 2);
figure;
plot(ds_Signal(1:50))
title("downsampled signal")
ylabel("magnitude")

myFreq = fft(ds_Signal);
figure;
plot(abs(myFreq))
title("Frequency Spectrum")
xlabel("Frequency (Hz)")