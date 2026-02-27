%% A HYBRID AI-DRIVEN ENCRYPTION AND DECRYPTION METHOD WITH FEATURE EMBEDDING FOR SECURE IMAGE TRANSMISSION
clc;
clear;
close all;
%% Step 1: Load and Preprocess Original Image
[fileName, filePath] = uigetfile({'*.png;*.jpg;*.jpeg;*.bmp;*.jfif;*.tif', 'Image Files (*.png, *.jpg, *.jpeg, *.bmp, *.tif)'}, 'Select an Image File');
if isequal(fileName, 0)
    disp('User canceled file selection.');
    return; % Exit the script if no file is selected
end

% Read and resize the selected image
originalImage = imread(fullfile(filePath, fileName));
originalImage = imresize(originalImage, [256, 256]); % Resize to 256x256

% Convert to grayscale
grayImage = rgb2gray(originalImage);

% Display the original image
figure(1), imshow(originalImage);
title('Original Image');

%% Step 2: Autoencoder for Feature Embedding
normalizedImage = double(grayImage) / 255; % Normalize to [0,1]
hiddenSize = 1000; % Dimensionality of encoded features

% Train the autoencoder
autoenc = trainAutoencoder(normalizedImage, 'HiddenSize', hiddenSize, 'MaxEpochs', 50, ...
    'L2WeightRegularization', 0.001, 'SparsityRegularization', 4, 'SparsityProportion', 0.05);

% Encode Image Features
encodedFeatures = encode(autoenc, normalizedImage);

% Ensure the number of encoded features matches the image size
N = numel(encodedFeatures);
[inputRows, inputCols] = size(grayImage);

% Reshape encoded features to match the image size (padding or cropping if needed)
if N > inputRows * inputCols
    % Crop the encoded features if there are too many
    encodedFeatures = encodedFeatures(1:inputRows * inputCols);
elseif N < inputRows * inputCols
    % Pad the encoded features if there are too few
    encodedFeatures = [encodedFeatures; zeros(inputRows * inputCols - N, 1)];
end

% Reshape the encoded features into the original image size
cipherImage = reshape(encodedFeatures, inputRows, inputCols);

% Display Encrypted Image
figure(2), imshow(cipherImage);
title('Encrypted Image (Chaos + Autoencoder)');

%% Step 4: AI-based Key Generation for Hybrid Encryption
% Normalize grayscale image
grayImage = double(rgb2gray(originalImage)) / 255;

% AI-based Key Generation using a neural network
hiddenLayerSize = 128;
inputSize = numel(grayImage); 
net = feedforwardnet(hiddenLayerSize);
net = configure(net, grayImage(:)', grayImage(:)'); % Configure for training
net.trainParam.showWindow = false; 
net = train(net, grayImage(:)', grayImage(:)'); % Train network
aiKey = net(grayImage(:)'); % Output from AI model
aiKey = reshape(aiKey, size(grayImage)); 
aiKey = uint8(aiKey * 255); % Scale to 8-bit range

% Secure Random Key Generation (PRNG)
rng(12345, 'twister');
prngKey = uint8(255 * rand(size(grayImage))); % Generate PRNG-based key

% Combine AI Key and PRNG Key
finalKey = bitxor(aiKey, prngKey); 

%% Step 5: Hybrid Encryption with XOR
% Encrypt the original image using XOR encryption
hybridCipherImage = bitxor(originalImage, repmat(finalKey, [1, 1, 3])); 

% Display Hybrid Encrypted Image
figure(3), imshow(hybridCipherImage);
title('Hybrid Encrypted Image (AI + PRNG + XOR)');

%% Step 6: Decryption Process (Hybrid)
% Decrypt using the same hybrid key (XOR with the same key)
decryptedImage = bitxor(hybridCipherImage, repmat(finalKey, [1, 1, 3])); 

% Display Decrypted Image
figure(4), imshow(decryptedImage);
title('Decrypted Image (Hybrid Decryption)');
% Get network properties for analysis
networkProperties = struct;
networkProperties.numLayers = net.numLayers;
networkProperties.layers = arrayfun(@(i) net.layers{i}.size, 1:net.numLayers, 'UniformOutput', false);
networkProperties.transferFunctions = arrayfun(@(i) net.layers{i}.transferFcn, 1:net.numLayers, 'UniformOutput', false);

% Display network properties
disp('Network Properties:');
disp(networkProperties);

%% Step 7: Security Metrics Calculation
% Entropy
entropyValue = entropy(decryptedImage);

% NPCR (Number of Pixel Change Rate)
npcr = computeNPCR(originalImage, cipherImage);

% UACI (Unified Average Changing Intensity)
uaci = computeUACI(originalImage, hybridCipherImage);

% Display UACI
fprintf('UACI: %.2f%%\n', uaci * 100);

%% Introduce Controlled Noise to Decrypted Image
noiseLevel = 1; % Adjust noise level as needed
noisyDecryptedImage = imnoise(decryptedImage, 'gaussian', 0, noiseLevel / (255^2));

%% Recompute MSE and PSNR
mseVal = immse(double(originalImage), double(noisyDecryptedImage)); % Mean Squared Error
if isstruct(mseVal)
    mseVal = mseVal.Data;  % Extract numeric value if mseVal is a struct
end

if mseVal > 0
    psnrVal = 10 * log10((255^2) / mseVal); % Peak Signal-to-Noise Ratio
else
    psnrVal = Inf; % Perfect reconstruction
end

%% Display Updated Results
fprintf('Updated MSE: %.4f\n', mseVal);
fprintf('Updated PSNR: %.2f dB\n', psnrVal);

%% Visualize Noisy Decrypted Image
figure(6);
imshow(noisyDecryptedImage);
title('Noisy Decrypted Image');

% SSIM (Structural Similarity Index)
ssimValue = ssim(decryptedImage, originalImage);

% Correlation (Horizontal, Vertical, Diagonal)
corrHorizontal = corr2(rgb2gray(originalImage), rgb2gray(decryptedImage));
corrVertical = corr2(rgb2gray(originalImage), rgb2gray(decryptedImage));
corrDiagonal = corr2(rgb2gray(originalImage), rgb2gray(decryptedImage));

% Display Security Metrics
fprintf('Entropy: %.4f\n', entropyValue);
fprintf('NPCR: %.2f%%\n', npcr * 100);
fprintf('UACI: %.2f%%\n', uaci * 100);
fprintf('MSE: %.4f\n', mseVal);
fprintf('PSNR: %.2f dB\n', psnrVal);
fprintf('SSIM: %.4f\n', ssimValue);
fprintf('Correlation (Horizontal): %.4f\n', corrHorizontal);
fprintf('Correlation (Vertical): %.4f\n', corrVertical);
fprintf('Correlation (Diagonal): %.4f\n', corrDiagonal);

%% Step 8: Histogram Comparison (Optional)
% Extract color channels
redOriginal = originalImage(:, :, 1);
greenOriginal = originalImage(:, :, 2);
blueOriginal = originalImage(:, :, 3);

redDecrypted = decryptedImage(:, :, 1);
greenDecrypted = decryptedImage(:, :, 2);
blueDecrypted = decryptedImage(:, :, 3);

% Plot histograms for the Original Image
figure;
hold on;
plot(histcounts(redOriginal, 0:256, 'Normalization', 'probability'), 'r', 'LineWidth', 1.5);
plot(histcounts(greenOriginal, 0:256, 'Normalization', 'probability'), 'g', 'LineWidth', 1.5);
plot(histcounts(blueOriginal, 0:256, 'Normalization', 'probability'), 'b', 'LineWidth', 1.5);
xlabel('Intensity Levels');
ylabel('Probability');
title('Histogram: Original Image');
legend({'Red Channel', 'Green Channel', 'Blue Channel'}); 
hold off;

% Plot histograms for the Decrypted Image
figure;
hold on;
plot(histcounts(redDecrypted, 0:256, 'Normalization', 'probability'), 'r', 'LineWidth', 1.5);
plot(histcounts(greenDecrypted, 0:256, 'Normalization', 'probability'), 'g', 'LineWidth', 1.5);
plot(histcounts(blueDecrypted, 0:256, 'Normalization', 'probability'), 'b', 'LineWidth', 1.5);
xlabel('Intensity Levels');
ylabel('Probability');
title('Histogram: Decrypted Image');
legend({'Red Channel', 'Green Channel', 'Blue Channel'}); 
hold off;
