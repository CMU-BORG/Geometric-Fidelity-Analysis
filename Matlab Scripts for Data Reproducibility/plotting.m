%% load inventory
clear all; close all; clc

currentPath = pwd;
root = currrentPath + "/Experimental Data/";

inventory_file = "DataInventory.xlsx";

inventory = readtable(root+inventory_file,"ReadVariableNames",true);

%% read values

alginateNDA = inventory.NDAPercent((inventory.NDAPercent < 10) & (string(inventory.Material) == "alginate"));
alginateLocalDev = inventory.LocalDeviationMean_mm_((inventory.NDAPercent < 10) & (string(inventory.Material) == "alginate"));

collagenNDA = inventory.NDAPercent((inventory.NDAPercent < 10) & (string(inventory.Material) == "collagen"));
collagenLocalDev = inventory.LocalDeviationMean_mm_((inventory.NDAPercent < 10) & (string(inventory.Material) == "collagen"));

pdmsNDA = inventory.NDAPercent((inventory.NDAPercent < 15) & (string(inventory.Material) == "pdms"));
pdmsLocalDev = inventory.LocalDeviationMean_mm_((inventory.NDAPercent < 15) & (string(inventory.Material) == "pdms"));

fiberNDA = inventory.NDAPercent((inventory.NDAPercent < 45) & (string(inventory.Material) == "fiber"));
fiberLocalDev = inventory.LocalDeviationMean_mm_((inventory.NDAPercent < 45) & (string(inventory.Material) == "fiber"));

% alginate lit
alginateLit = 10; 
alginateLitMin = 0; 
alginateLitMax = alginateLit;

%collagen lit
collagenLitMean = 0.029; collagenLitStd = 0.107;
collagenLitMin = collagenLitMean - collagenLitStd;
collagenLitMax = collagenLitMean + collagenLitStd;

%pdms lit
pdmsLitMean = 0.5; pdmsLitStd = 0.64; 
pdmsLitMin = pdmsLitStd - pdmsLitMean;
pdmsLitMax = pdmsLitStd + pdmsLitMean;

%fiber lit
fiberLitMean = 0.126; fiberLitStd = 0.067;
fiberLitMin = 0; 
fiberLitMax = 0.405;

%% plotting

colors = ["#648FFF"; "#785EF0"; "#DC267F"; "#FE6100"];

materialNDAData = [alginateNDA, collagenNDA, pdmsNDA, fiberNDA];
materialNDAMeans = mean(materialNDAData);
materialNDAStd = std(materialNDAData);

materialLocalData = [alginateLocalDev, collagenLocalDev, pdmsLocalDev, fiberLocalDev];
materialLocalMeans = mean(materialLocalData);
materialLocalStd = std(materialLocalData);

materialFidelity = figure;

%Plot Global Metrics
subplot(1, 2, 1);
hold on;

% Plot each of the 4 datasets as its own boxchart object
for k = 1:4
    b(k) = boxchart(k * ones(size(materialNDAData, 1), 1), materialNDAData(:, k));
    b(k).BoxFaceColor = colors(k);
    b(k).MarkerStyle = 'none';
    b(k).MarkerColor = colors(k); % Matches outlier color if MarkerStyle is re-enabled
end

s1 = scatter(ones(size(alginateNDA)), alginateNDA, 'filled');
s1.Jitter = 'on';               % Enable horizontal shifting
s1.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s1.MarkerFaceColor = colors(1);       
s1.MarkerFaceAlpha = 0.3;  
m1 = scatter(1, materialNDAMeans(1));
m1.MarkerFaceColor = colors(1);       
m1.Marker = "square";
%p1 = patch([0.5, 1.5, 1.5, 0.5], [alginateLitMin, alginateLitMin, alginateLitMax, alginateLitMax], 'b', 'FaceColor', colors(1), 'EdgeColor', 'none', 'FaceAlpha', 0.1);

s2 = scatter(2 * ones(size(collagenNDA)), collagenNDA, 'filled');
s2.Jitter = 'on';               % Enable horizontal shifting
s2.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s2.MarkerFaceColor = colors(2);       
s2.MarkerFaceAlpha = 0.3;  
m2 = scatter(2, materialNDAMeans(2));
m2.MarkerFaceColor = colors(2);       
m2.Marker = "square";

s3 = scatter(3 * ones(size(pdmsNDA)), pdmsNDA, 'filled');
s3.Jitter = 'on';               % Enable horizontal shifting
s3.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s3.MarkerFaceColor = colors(3);       % Black markers
s3.MarkerFaceAlpha = 0.3;  
m3 = scatter(3, materialNDAMeans(3));
m3.MarkerFaceColor = colors(3);       % Black markers
m3.Marker = "square";

s4 = scatter(4 * ones(size(fiberNDA)), fiberNDA, 'filled');
s4.Jitter = 'on';               % Enable horizontal shifting
s4.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s4.MarkerFaceColor = colors(4);       % Black markers
s4.MarkerFaceAlpha = 0.3;  
m4 = scatter(4, materialNDAMeans(4));
m4.MarkerFaceColor = colors(4);       % Black markers
m4.Marker = "square";

% Dummy black markers specifically for the legend icons
hSamples = scatter(nan, nan, 'o', 'filled', 'MarkerFaceColor', 'k', 'MarkerFaceAlpha', 0.3);
hMean    = scatter(nan, nan, 's', 'filled', 'MarkerFaceColor', 'k', 'MarkerEdgeColor', 'k');
%hPatch   = patch(nan, nan, [0.5, 0.5, 0.5], 'EdgeColor', 'none', 'FaceAlpha', 0.25);

hold off;
xticklabels({'Alginate', 'Collagen', 'PDMS', 'Fiber'})
title('Global Geometric Fidelity of Printed Materials')
ylabel('Normalized Deviation Area (%)')
legend([b(1), b(2), b(3), b(4), hSamples, hMean], ...
       {'Alginate', 'Collagen', 'PDMS', 'Fiber', 'Samples', 'Mean'}, ...
       'Location', 'northwest');
%ylim([0, 45]);


% Plot Local metrics
subplot(1, 2, 2);
hold on;

% Plot each of the 4 datasets as its own boxchart object
for k = 1:4
    b(k) = boxchart(k * ones(size(materialLocalData, 1), 1), materialLocalData(:, k));
    b(k).BoxFaceColor = colors(k);
    b(k).MarkerStyle = 'none';
    b(k).MarkerColor = colors(k); % Matches outlier color if MarkerStyle is re-enabled
end

s1 = scatter(ones(size(alginateLocalDev)), alginateLocalDev, 'filled');
s1.Jitter = 'on';               % Enable horizontal shifting
s1.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s1.MarkerFaceColor = colors(1);       
s1.MarkerFaceAlpha = 0.3;  
m1 = scatter(1, materialLocalMeans(1));
m1.MarkerFaceColor = colors(1);       
m1.Marker = "square";

s2 = scatter(2 * ones(size(collagenLocalDev)), collagenLocalDev, 'filled');
s2.Jitter = 'on';               % Enable horizontal shifting
s2.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s2.MarkerFaceColor = colors(2);       
s2.MarkerFaceAlpha = 0.3;  
m2 = scatter(2, materialLocalMeans(2));
m2.MarkerFaceColor = colors(2);       
m2.Marker = "square";
%p2 = patch([1.5, 2.5, 2.5, 1.5], [(collagenLitMin), (collagenLitMin), (collagenLitMax), (collagenLitMax)], 'b', 'FaceColor', colors(2), 'EdgeColor', 'none', 'FaceAlpha', 0.1);


s3 = scatter(3 * ones(size(pdmsLocalDev)), pdmsLocalDev, 'filled');
s3.Jitter = 'on';               % Enable horizontal shifting
s3.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s3.MarkerFaceColor = colors(3);       
s3.MarkerFaceAlpha = 0.3;  
m3 = scatter(3, materialLocalMeans(3));
m3.MarkerFaceColor = colors(3);       
m3.Marker = "square";
%p3 = patch([2.5, 3.5, 3.5, 2.5], [(pdmsLitMin), (pdmsLitMin), (pdmsLitMax), (pdmsLitMax)], 'b', 'FaceColor', colors(3), 'EdgeColor', 'none', 'FaceAlpha', 0.1);

s4 = scatter(4 * ones(size(fiberLocalDev)), fiberLocalDev, 'filled');
s4.Jitter = 'on';               % Enable horizontal shifting
s4.JitterAmount = 0.15;         % Max distance to shift points from the center axis
s4.MarkerFaceColor = colors(4);       
s4.MarkerFaceAlpha = 0.3;  
m4 = scatter(4, materialLocalMeans(4));
m4.MarkerFaceColor = colors(4);       
m4.Marker = "square";
%p4 = patch([3.5, 4.5, 4.5, 3.5], [(fiberLitMin), (fiberLitMin), (fiberLitMax), (fiberLitMax)], 'b', 'FaceColor', colors(4), 'EdgeColor', 'none', 'FaceAlpha', 0.1);

% Dummy black markers specifically for the legend icons
hSamples = scatter(nan, nan, 'o', 'filled', 'MarkerFaceColor', 'k', 'MarkerFaceAlpha', 0.3);
hMean    = scatter(nan, nan, 's', 'filled', 'MarkerFaceColor', 'k', 'MarkerEdgeColor', 'k');
%hPatch   = patch(nan, nan, [0.5, 0.5, 0.5], 'EdgeColor', 'none', 'FaceAlpha', 0.25);

hold off;
xticklabels({'Alginate', 'Collagen', 'PDMS', 'Fiber'})
title('Local Geometric Fidelity of Printed Materials')
ylabel('Average Deviation Distance (mm)')
legend([b(1), b(2), b(3), b(4), hSamples, hMean], ...
       {'Alginate', 'Collagen', 'PDMS', 'Fiber', 'Samples', 'Mean', }, ...
       'Location', 'northwest');
%ylim([0, 1.2]);

%%
saveas(materialFidelity,root + "/materialFidelity.svg",'svg');