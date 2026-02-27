clc;
clear;
close all;

% Create a figure for the block diagram
figure('Position', [100, 100, 900, 800]);
hold on;

% Define block texts
blocks = {
    'Start', ...
    'Load and Preprocess Image', ...
    'Convert to Grayscale', ...
    'Normalize Image', ...
    'Feature Embedding using Autoencoder', ...
    'AI-based Key Generation (Neural Network)', ...
    'PRNG Key Generation', ...
    'Combine Keys (AI + PRNG)', ...
    'Hybrid Encryption (XOR)', ...
    'Display Encrypted Image', ...
    'Hybrid Decryption (XOR)', ...
    'Display Decrypted Image', ...
    'Add Controlled Noise', ...
    'Security Metrics Calculation', ...
    'Histogram Comparison (Optional)', ...
    'End'
};

% Define positions for blocks
x = 5;  % Fixed x-position for vertical alignment
yStart = 95;  % Starting y-position
yGap = 5;  % Gap between blocks
blockHeight = 5;  % Height of each block
blockWidth = 40;  % Width of each block

% Store positions for arrows
blockCenters = [];

% Plot blocks
for i = 1:length(blocks)
    y = yStart - (i - 1) * (blockHeight + yGap);
    rectangle('Position', [x, y, blockWidth, blockHeight], 'FaceColor', [0.8, 0.9, 1], 'EdgeColor', 'b');
    text(x + blockWidth / 2, y + blockHeight / 2, blocks{i}, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 10);
    
    % Store center positions of blocks for arrows
    blockCenters(i, :) = [x + blockWidth / 2, y + blockHeight / 2];
end

% Draw arrows between blocks
for i = 1:length(blockCenters) - 1
    x1 = blockCenters(i, 1);
    y1 = blockCenters(i, 2) - blockHeight / 2;
    x2 = blockCenters(i + 1, 1);
    y2 = blockCenters(i + 1, 2) + blockHeight / 2;
    
    % Create arrow annotations
    annotation('arrow', ...
        [(x1 + 10) / 90, (x2 + 10) / 90], ...  % Normalized X positions for annotation
        [y1 / 100, y2 / 100], ...               % Normalized Y positions for annotation
        'Color', 'k', 'LineWidth', 1.5);
end

% Customize plot
axis off;
title('Hybrid AI-driven Encryption and Decryption Block Diagram', 'FontSize', 12);
hold off;
