% NPCR (Number of Pixel Change Rate) Calculation
function npcr = computeNPCR(originalImage, cipherImage)
    originalImage = double(originalImage);
    cipherImage = double(cipherImage);
    diff = originalImage ~= cipherImage;
    npcr = sum(diff(:)) / numel(originalImage);
end


