clearvars

% the cascading filter problem. Convoling the two filters is the solution 
fs = 22050;

low_p = fir1(20, 5500/(fs/2), "low", hamming(21));
[H_low, f_low] = freqz(low_p, 1, 1024, fs);

high_p = fir1(20, 3000/(fs/2), "high", hamming(21));
[H_high, f_high] = freqz(high_p, 1, 1024, fs);

cascaded_bandpass = conv(low_p, high_p);
[H_bandpass, f_bandpass] = freqz(cascaded_bandpass, 1, 1024, fs);

gcf = figure;
subplot(3, 1, 1)
plot(f_low, abs(H_low))
title("low pass filter")
hold on
subplot(3, 1, 2)
plot(f_high, abs(H_high))
title("high pass filter")
subplot(3, 1, 3)
plot(f_bandpass, abs(H_bandpass))
title("cascaded filter")
hold off

saveas(gcf, "problem_3Midterm.png")
