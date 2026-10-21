clearvars

im = imread("C:\Users\ma45239\Downloads\Waterloo.jpg");
[orig_im_row, orig_im_col, ~] = size(im);

if ndims(im) == 3
    g_scale_im = rgb2gray(im);
    [row, col] = size(g_scale_im);
end
gcf = figure;
imshow(g_scale_im)
title(sprintf('Original grayscale image: %d x %d', row, col))
saveas(gcf, 'Waterloo_greyscale.png')


F=fft2(g_scale_im);
shifted_F = fftshift(F);
gcf = figure;
imagesc(log1p(abs(shifted_F)));
title('magnitude of FFT');
saveas(gcf, 'Waterloo_greyscale_2dFFT.png')

%gcf = figure;
%imagesc(log1p(abs(shifted_F)));
%title('Log magnitude of FFT');

zip = 2.0;
zip_row = max(1, round(row * zip));
zip_col = max(1, round(col * zip));

% Zero-pad the centered spectrum to interpolate the image.
interpolation_buffer = zeros(zip_row, zip_col);
r0 = floor((zip_row - row) / 2) + 1; % floor rounds down
c0 = floor((zip_col - col) / 2) + 1;
interpolation_buffer(r0:r0 + row - 1, c0:c0 + col - 1) = shifted_F;
gcf = figure;
imagesc(log1p(abs(interpolation_buffer)))
title('padded magnitude of FFT');
saveas(gcf, 'Waterloo_greyscale_2dFFT_padded.png')

zip_buffer = ifftshift(interpolation_buffer); % need to shift back since we shifted with the fft

%zip_complex = ifft2(interpolation_buffer) * (zip_row * zip_col) / (row * col);
zip_complex = ifft2(zip_buffer) * (zip_row * zip_col) / (row * col);
img_out = real(zip_complex);
gcf = figure;
imshow(img_out, [])
[row, col] = size(img_out);
title(sprintf('Interpolated grayscale image: %d x %d', row, col))
saveas(gcf, 'Waterloo_greyscale_Interpolated.png')

