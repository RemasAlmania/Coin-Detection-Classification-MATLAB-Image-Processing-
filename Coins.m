clc; clear; close all;

%% Read the image
img = imread('coins(1).png');
figure, imshow(img);
title('Original Image');

% Convert to grayscale if the image is RGB
if size(img, 3) == 3
    grayImg = rgb2gray(img);
else
    grayImg = img;
end

%% Histogram of original grayscale image with Otsu threshold
level = graythresh(grayImg);          % value between 0 and 1

figure;
imhist(grayImg);                     
hold on;

thrGray = level * 255;                % convert to 0–255 range
xline(thrGray, 'r', 'LineWidth', 2);  % threshold line

yl = ylim;
text(30, 0.9*yl(2), 'Background', 'Color', 'b', ...
     'FontSize', 12, 'FontWeight', 'bold');
text(180, 0.9*yl(2), 'Foreground', 'Color', 'b', ...
     'FontSize', 12, 'FontWeight', 'bold');

title('Histogram of Original Image');
xlabel('Gray Level');
ylabel('Frequency');
hold off;

%% Threshold the image and clean the mask
bw = imbinarize(grayImg, level);

% Make sure coins are white
if mean(grayImg(bw)) < mean(grayImg(~bw))
    bw = ~bw;
end

bw = bwareaopen(bw, 50);
bw = imfill(bw, 'holes');
bw = imclearborder(bw);

figure, imshow(bw);
title('Binary Mask');

%% Label coins and count them
[labeledImg, numCoins] = bwlabel(bw);
fprintf('Total number of coins: %d\n', numCoins);

%% Measure properties
stats = regionprops(labeledImg, 'EquivDiameter', 'Centroid');
diameters = [stats.EquivDiameter]';

%% Classify coins (small / large) using k-means
[idx, centers] = kmeans(diameters, 2, 'Replicates', 5);
[~, order] = sort(centers);

smallGroup = idx == order(1);    % smaller diameter
largeGroup = idx == order(2);    % larger diameter

numSmall = sum(smallGroup);
numLarge = sum(largeGroup);

fprintf('Small coins: %d\n', numSmall);
fprintf('Large coins: %d\n', numLarge);

%% Show labeled coins on original image (S / L)
figure, imshow(img);
title('Coin Classification (S = small, L = large)');
hold on;

for i = 1:numCoins
    c = stats(i).Centroid;
    if smallGroup(i)
        text(c(1), c(2), sprintf('S%d', i), 'Color', 'y', 'FontWeight', 'bold');
    else
        text(c(1), c(2), sprintf('L%d', i), 'Color', 'c', 'FontWeight', 'bold');
    end
end
hold off;

%% Pseudo-colored coins with numbers 
rgbLabelImg = label2rgb(labeledImg, 'jet', 'k', 'shuffle');
figure, imshow(rgbLabelImg);
title('Pseudo-colored Coins');
hold on;

for i = 1:numCoins
    c = stats(i).Centroid;
    text(c(1), c(2), sprintf('%d', i), ...
         'Color', 'w', 'FontSize', 12, 'FontWeight', 'bold');
end
hold off;

%% frequency of small vs large coins 
figure;
counts = [numSmall, numLarge];          
bar(counts);
set(gca, 'XTick', 1:2, 'XTickLabel', {'Small', 'Large'});
xlabel('Coin Type');
ylabel('Frequency');
title('Number of Small and Large Coins');
grid on;


