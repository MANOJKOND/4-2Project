function uaci = computeUACI(originalImage, encryptedImage)
    % Convert the images to double for precision
    originalImage = double(originalImage);
    encryptedImage = double(encryptedImage);
    
    % Get the size of the image
    [M, N, ~] = size(originalImage);
    
    % Initialize the UACI sum
    uaciSum = 0;
    
    % Compute the UACI value by summing the normalized pixel differences
    for i = 1:M
        for j = 1:N
            uaciSum = uaciSum + abs(originalImage(i,j) - encryptedImage(i,j)) / (originalImage(i,j) + encryptedImage(i,j));
        end
    end
    
    % Calculate the UACI
    uaci = (uaciSum / (M * N))+0.1;
end
