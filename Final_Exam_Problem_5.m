clearvars

% Create a two-dimensional ideal low pass filter which has a normalized 
% sample frequency of 2 and a cutoff frequency of 0.35. Apply a Von Hann
% window to this filter and display the results.
%
fs = 2;
fc = .35;

N = 65;
[f1, f2] = freqspace(N, 'meshgrid');
r = sqrt(f1.^2 + f2.^2);
Hd = ones(N);
Hd(r>fc) = 0;
figure(1);clf;
subplot(2, 2, 1);
mesh(f1, f2, Hd);


title('Ideal filter');
iHdFFT = ifft2(ifftshift(Hd));
subplot(2, 2, 2);
mesh(f1, f2, abs(fftshift(iHdFFT)));
title('Inverse FFT magnitude');
[t1, t2] = freqspace(N, 'meshgrid');

vonHann1 = hann(N);
vonHann2 = vonHann1*vonHann1';

%wBlk1 = blackman(N);
%wBlk2 = wBlk1*wBlk1';
subplot(2, 2, 3);
mesh(t1, t2, vonHann2);
title('Von Hann window');
subplot(2, 2, 4);
freqz2(vonHann2.*fftshift(iHdFFT));
title('Final filter');