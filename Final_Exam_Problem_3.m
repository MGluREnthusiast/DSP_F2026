clearvars 

fs =22050;
T = 1/fs;
%nT = [0:11024]*T;

sawtooth_series = fouriersaw(fs, 2^15, 440, fix(( fs/2/440 + 1)/2));
sound(sawtooth_series)

%center frequency of 2200 
% bandwith of 3080
% peak gain of 4
A = 4;
bw = 3080;
f0 = 2200;
%Achi = 4 + .8/sqrt(2);
%Achi = A - (A-l)/sqrt(2);
[num2, den2] = equalizer2(f0, A, bw, fs);

% Filter the original signal
s2 = filter(num2, den2, sawtooth_series);
% With both equalizer filters
sound(s2, fs);

figure;
subplot(2, 1, 1)
N = length(sawtooth_series);
Y = fft(sawtooth_series);
P2 = abs(Y/N);
plot(P2)
title("Frequency Spectrum of 440Hz Sawtooth")
ylabel("Amplitude")
xlabel("Frequency in Hz")
xlim([0 fs/2])
subplot(2, 1, 2)
[H, f] = freqz([num2, den2], 2048, fs);
plot(f, 20*log10(abs(H)));
ylabel("Magnitude in Db")
xlabel('Frequency (Hz)')
title("Frequency Response of Equalizer Filter")


function saw = fouriersaw(fs, pts, f0, terms)
    T = 1/fs;
    n = 1:pts;
    nT = n*T;
    w = 2*f0*pi;
    saw = zeros(1, length(nT));
    for k = 1:terms
       saw = saw + 1/(2*k*pi)*sin(k*w*nT);
    end
end

function [num, den] = equalizer2(f0, A, bw, fs, Abw)
    %
    %equalizer2.m - Creates a second order parametric equalizer
    %
    % [num den] = equalizer2(f0, A, bw, fs, Abw);
    %
    % f0 - center frequency
    % f0 = 0 for a low pass shelving filter
    % f0 = fs/2 for a high pass shelving fitler
    % 0 < f0 < fs/2 creates a peak or notch filter
    % A - the peak or notch gain
    % A > 1 for a peak or boost filter
    % 0 < A < 1 for a notch or cut filter
    % bw - bandwidth in Hz
    % fs - sample frequency in Hz
    % Abw - the gain at bandwidth frequency
    % Abw defaults to A - (A-l)/sqrt(2)
    if (nargin < 4 || nargin > 5)
      disp('error');
      disp('Usage: [num den] = equalizer2(f0, A, bw, fs, Abw);');
      disp('[num den] = equalizer2(f0, A, bw, fs);');
      return;
    end 
    
    if (nargin == 4)
      Abw = A - (A-1)/sqrt(2);
    end
    
    f0 = f0/fs; w0 = 2*pi*f0;
    bw = 2*pi*(bw/fs);
    B = sqrt((Abw^2 - 1)/(A^2 - Abw^2))*tan(bw/2);
    a0 = (1 + A*B) ;
    a1 = -2*cos(w0);
    a2 = 1 - A*B;
    b0 = 1 + B;
    b1 = -2 *cos(w0);
    b2 = 1 - B;
    num = [a0 a1 a2]/b0;
    den = [b0 b1 b2]/b0;
    return;
end