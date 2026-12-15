clearvars

dfile = "";
if(dfile == "")
[fname, pname] = uigetfile('*.*', "Select DICOM image File");
dfile = strcat(pname, fname);
end


% Get DICOM info from input image.
info = dicominfo(dfile);
exam = info.StudyID;
series = info.SeriesNumber;
patient_name = info.PatientName;
% display( patient_name);
MR_img = dicomread(info);
figure();
%image(MR_img);
max_pixel = max(max(MR_img));
imshow(MR_img, [0 max_pixel] );
title("MR Grayscale")
gray = im2double(MR_img); % Normalize image for 'sobel'

% 2D Sobel Filter
sobel_threshold = 0.05; % use threshold values from 0.01 to 1.0
edgeIm = sobel(gray, sobel_threshold);
figure();
im3 = repmat(edgeIm, [1 1 3]);
image(im3);
sobel_str = sprintf('Sobel filter with threshold = %f',sobel_threshold);
title(sobel_str);

% Use Matlab edge filter with Sobel option
edgeIm2 = edge(MR_img, "Sobel");
figure();
im4 = repmat(edgeIm2, [1 1 3]);
image(im4);
title('MATLAB edge function with Sobel');


function edgeImage = sobel(originalImage, threshold) %#codegen
    assert(isa(originalImage, 'double'));
    assert(isa(threshold, 'double'));
    
    k = [1 2 1; 0 0 0; -1 -2 -1];
    H = conv2(double(originalImage),k, 'same');
    V = conv2(double(originalImage),k','same');
    E = sqrt(H.*H + V.*V);
    edgeImage = uint8((E > threshold) * 255);
end
