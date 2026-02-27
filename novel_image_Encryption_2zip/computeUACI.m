
function uaci = computeUACI(img1,img2)
img1 = double(img1);
img2 = double(img2);
uaci = mean(abs(img1(:)-img2(:))/255);
end
