% Objective function for optimization
function cost = optimizationObjective(params, originalImage, autoenc)
    % Modify parameters (e.g., chaotic system parameter 'a') and recalculate encryption-decryption
    a = params(3);
    
    % Re-run encryption-decryption with optimized parameters
    x = chaosSequence(a, numel(originalImage));
    cipherFeatures = mod(encode(autoenc, originalImage) + x(:), 1);
    decryptedImage = decode(autoenc, reshape(mod(cipherFeatures - x(:), 1), size(originalImage)));

    % Calculate Performance Metrics for the current parameters
    mse = mean((double(originalImage(:)) - double(decryptedImage(:))).^2);
    ssimValue = ssim(decryptedImage, originalImage);
    
    % Objective: Minimize MSE and maximize SSIM
    cost = mse - ssimValue; % This can be refined further based on your goal
end

% Chaotic Sequence Generator
function x = chaosSequence(a, N)
    x = zeros(1, N);
    x(1) = rand; % Initial value
    for i = 2:N
        x(i) = a * x(i-1) * (1 - x(i-1)); % Logistic map
    end
end
