%% EXISTING METHOD (IEEE BASE PAPER)
% Chaos-based Image Encryption using:
% 1) Logistic Map -> Confusion & Diffusion
% 2) Improved Chirikov Map -> Permutation

clc;
clear;
close all;

%% Step 1: Load Image
[file, path] = uigetfile({'*.png;*.jpg;*.jpeg;*.bmp;*.jfif','Image Files'}, ...
                          'Select Image');
if isequal(file,0)
    disp('No image selected');
    return;
end

img = imread(fullfile(path,file));
img = imresize(img,[256 256]);

figure;
imshow(img);
title('Original Image');

%% Step 2: Separate RGB Channels
R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

%% Step 3: Logistic Map (Confusion & Diffusion)
r  = 3.99;
x0 = 0.2345;

keyR = reshape(uint8(mod(logisticMap(numel(R),x0,r)*255,256)),size(R));
keyG = reshape(uint8(mod(logisticMap(numel(G),x0+0.1,r)*255,256)),size(G));
keyB = reshape(uint8(mod(logisticMap(numel(B),x0+0.2,r)*255,256)),size(B));

% XOR Diffusion
DR = bitxor(R,keyR);
DG = bitxor(G,keyG);
DB = bitxor(B,keyB);

%% Step 4: Improved Chirikov Map (Permutation)
[rows, cols] = size(R);
perm = chirikovPermutation(rows*cols, 0.7, 0.3);

DRp = reshape(DR,[],1); DRp = DRp(perm);
DGp = reshape(DG,[],1); DGp = DGp(perm);
DBp = reshape(DB,[],1); DBp = DBp(perm);

ER = reshape(DRp,rows,cols);
EG = reshape(DGp,rows,cols);
EB = reshape(DBp,rows,cols);

cipher = cat(3,ER,EG,EB);

figure;
imshow(cipher);
title('Encrypted Image');

%% Step 5: Decryption (Reverse Order)
% Inverse permutation
invPerm = zeros(size(perm));
invPerm(perm) = 1:length(perm);

UR = reshape(ER,[],1); UR = UR(invPerm);
UG = reshape(EG,[],1); UG = UG(invPerm);
UB = reshape(EB,[],1); UB = UB(invPerm);

UR = reshape(UR,rows,cols);
UG = reshape(UG,rows,cols);
UB = reshape(UB,rows,cols);

% Reverse XOR Diffusion
RR = bitxor(UR,keyR);
RG = bitxor(UG,keyG);
RB = bitxor(UB,keyB);

decrypted = cat(3,RR,RG,RB);

figure;
imshow(decrypted);
title('Decrypted Image');

%% Step 6: Histogram Analysis (Like Proposed Method)

% Original image histograms
R_orig = img(:,:,1);
G_orig = img(:,:,2);
B_orig = img(:,:,3);

% Decrypted image histograms
R_dec = decrypted(:,:,1);
G_dec = decrypted(:,:,2);
B_dec = decrypted(:,:,3);

% ----- Original Image Histogram -----
figure;
hold on;
plot(histcounts(R_orig,0:256,'Normalization','probability'),'r','LineWidth',1.5);
plot(histcounts(G_orig,0:256,'Normalization','probability'),'g','LineWidth',1.5);
plot(histcounts(B_orig,0:256,'Normalization','probability'),'b','LineWidth',1.5);
xlabel('Intensity Levels');
ylabel('Probability');
title('Histogram: Original Image');
legend('Red Channel','Green Channel','Blue Channel');
grid on;
hold off;

% ----- Decrypted Image Histogram -----
figure;
hold on;
plot(histcounts(R_dec,0:256,'Normalization','probability'),'r','LineWidth',1.5);
plot(histcounts(G_dec,0:256,'Normalization','probability'),'g','LineWidth',1.5);
plot(histcounts(B_dec,0:256,'Normalization','probability'),'b','LineWidth',1.5);
xlabel('Intensity Levels');
ylabel('Probability');
title('Histogram: Decrypted Image');
legend('Red Channel','Green Channel','Blue Channel');
grid on;
hold off;

%% Step 7: Security Metrics
fprintf('Entropy (Original Image): %.4f\n', entropy(img));
fprintf('Entropy (Encrypted Image): %.4f\n', entropy(cipher));
fprintf('NPCR: %.2f %%\n', computeNPCR(img,cipher)*100);
fprintf('UACI: %.2f %%\n', computeUACI(img,cipher)*100);

disp('Existing Method with Two Chaotic Maps Completed Successfully');

%% -------- Logistic Map Function --------
function x = logisticMap(N,x0,r)
    x = zeros(N,1);
    v = x0;
    for i = 1:N
        v = r * v * (1 - v);
        x(i) = v;
    end
end

%% -------- Improved Chirikov Map Function --------
function p = chirikovPermutation(N,k,h)
    x = rand;
    y = rand;
    seq = zeros(N,1);
    for i = 1:N
        y = mod(y + k*sin(2*pi*x),1);
        x = mod(x + y + h,1);
        seq(i) = x;
    end
    [~,p] = sort(seq);
end
