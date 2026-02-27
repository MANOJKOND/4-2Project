
function npcr = computeNPCR(img1,img2)
img1 = double(img1);
img2 = double(img2);
diff = img1 ~= img2;
npcr = sum(diff(:))/numel(img1);
end
