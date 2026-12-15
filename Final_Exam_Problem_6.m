clearvars

hr = [50 80 100 75 60 125 40 30];
wr = [80 60 80 100 50 50 100 60];
f = hr(1)*ones(1, wr(1));
for i=2:length(hr)
    f = [f hr(i)*ones(1, wr(i))];
end

fsig = f;
figure;
cwt(fsig, 'morse');
title("Morse Wavelet CWT")
figure;
cwt(fsig, 'amor');
title("Amor Wavelet CWT")
figure;
cwt(fsig, 'bump');
title("Bump Wavelet CWT")
