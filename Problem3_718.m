clearvars
fs = 1500;T = 1/fs;
Pts = 1024;
t = 0:T:(Pts - 1)*T;
s = chirp(t, 0, Pts*T, 400);
% we want to sample at 3500 Hz this means we need to find the LCM between
% 3500 Hz and 1500 Hz
signal_lcm = lcm(1500, 3500);
upsample_factor = signal_lcm/1500;
downsample_factor = signal_lcm/3500;

nT = [0:Pts-1]*T;
figure(1);clf;
% find rational scale factors
sUp = upsample(s, upsample_factor); %upsample by 7


% %Create interpolation filter
fpass = 400;
rPass = .001;
fstop = 750;
rStop = .001;
F = ([fpass fstop]);M = ([1 0]);
Dev = [rPass rStop];
[N F A W] = firpmord(F, M, Dev, upsample_factor*fs); % parks mcclelalan optimal FIR filter order estimation
h1 = firpm(N, F, A, W); % parks mcclellan FIR filter 
% %Filter result
sF = filter(h1, 1, sUp);
% Down sample by factor of 'p'
sUpDn = downsample(sF, downsample_factor);
nTDn = [0:Pts*upsample_factor/downsample_factor]*downsample_factor*T/upsample_factor;
stem(nTDn, upsample_factor*sUpDn, 'Markersize', 1);
axis([.05 .06 -1.2 1.2]);
title('Final signal');
xlabel('time in seconds');
ylabel('voltage');

