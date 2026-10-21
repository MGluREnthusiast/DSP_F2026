clearvars


fs = 48000;
fs_resample = 44100;

freq = 500;
% note each t2 = 0.02 since its equivilent to 20 ms
t=linspace(0, 0.02, 0.02*fs);

out = sin(2*pi*t*freq);

gcf= figure;

plot(t, out);
title("original waveform at 48000 Hz")
saveas(gcf, "Midterm_problem2_presamp.png")

[p, q] = rat(fs_resample, fs);
out_resample = resample(out, fs_resample, fs);
t_resample=linspace(0, 0.02, 0.02*fs_resample);


gcf = figure;

plot(t_resample, out_resample);
title("resampled waveform at 44100 Hz")
ylim([-1 1])
saveas(gcf, "Midterm_problem2_postsamp.png")