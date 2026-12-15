clearvars

b = [1 2 2];              % 1D FIR coefficients
h2 = b(:) * b(:).';       % 2D separable impulse response

N=65;
figure;
freqz2(h2, [N, N]);
title('Frequency Response');