clearvars

Size = 30;

rect = rectwin(Size);
tri= triang(Size);
hammin = hamming(Size);
von_hann = hann(Size);
black_m = blackman(Size);

gcf = figure;
plot(1:Size, rect, 'DisplayName', "Rectangle Window");
hold on
plot(1:Size, tri, 'DisplayName', "Triangle Window");
plot(1:Size, hammin, 'DisplayName', "Hamming Window");
plot(1:Size, von_hann, 'DisplayName', "Von Hamm Window");
plot(1:Size, black_m, 'DisplayName', "Blackman Window");
xlim([-0.1, 30.1])
ylim([0 1.2])
title("window impulse response functions")
legend;
hold off

saveas(gcf, "Windows_problem_4midterm.png")