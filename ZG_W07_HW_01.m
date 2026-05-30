clear
clc
close all

%% 标准数据
x = 0:0.01:6.28;
y = sin(x);

%% 数据缺失
T = load("missing_data.mat");
Araw = T.T;
A = Araw;
A = fillmissing(A, "movmedian", 280, "DataVariables", "y");
f01 = figure(1);
f01.Position = [0, 0, 600, 450];
grid on;
hold on;
p01 = plot(A.x, A.y, "linewidth", 0.75, "Color", [0.8500, 0.3250, 0.0980]);
p02 = plot(Araw.x, Araw.y, "linewidth", 0.75, "Color", [0, 0.4470, 0.7410]);
legend([p01, p02], "Filled Data", "Raw Data")
title("Fixed Missing Data", "FontSize", 18, "FontWeight", "bold")
set(gca, "FontName", "Times New Roman", "FontSize", 12)
exportgraphics(gcf, "01_missing_data.png", "Resolution", 600);

%% 数据噪音
Braw = A;
B = Braw;
B = smoothdata(B, "sgolay", "SmoothingFactor", 0.25, "DataVariables", "y");
f02 = figure(2);
f02.Position = [0, 0, 600, 450];
grid on;
hold on;
p03 = plot(B.x, B.y, "linewidth", 1, "Color", [0.8500, 0.3250, 0.0980]);
p04 = plot(Braw.x, Braw.y, "linewidth", 0.75, "Color", [0, 0.4470, 0.7410]);
uistack(p03, "top");
legend([p03, p04], "Smoothed Data", "Raw Data")
title("Fixed Noise Data", "FontSize", 18, "FontWeight", "bold")
set(gca, "FontName", "Times New Roman", "FontSize", 12)
exportgraphics(gcf, "02_noise_data.png", "Resolution", 600);

%% 数据归一化
Craw = B;
C = Craw;
C = normalize(C, "range", [-1,1], "DataVariables", "y");
f03 = figure(3);
f03.Position = [0, 0, 600, 450];
grid on;
hold on;
p05 = plot(C.x, C.y, "linewidth", 1, "Color", [0.4660, 0.6740, 0.1880]);
p06 = plot(Craw.x, Craw.y, "linewidth", 0.75, "Color", [0.8500, 0.3250, 0.0980]);
p07 = plot(Braw.x, Braw.y, "linewidth", 0.75, "Color", [0, 0.4470, 0.7410]);
uistack(p06, "top");
uistack(p05, "top");
legend([p05, p06, p07], "Normalized Data", "Smoothed Data", "Raw Data")
title("Normalized Data", "FontSize", 18, "FontWeight", "bold")
set(gca, "FontName", "Times New Roman", "FontSize", 12)
exportgraphics(gcf, "03_normalize_data.png", "Resolution", 600);

%% 数据对比
f04 = figure(4);
f04.Position = [0, 0, 600, 450];
grid on;
hold on;
bar(C.y-y', "Edgecolor", "none");
title("Normalized Data Error", "FontSize", 18, "FontWeight", "bold")
set(gca, "FontName", "Times New Roman", "FontSize", 12)
exportgraphics(gcf, "04_normalized_data_error.png", "Resolution", 600);

%% 数据离群
T = load("outlier_data.mat");
Draw = T.T;
D = Draw;
outlierIndices = ~isbetween(D,-1,1.2,"DataVariables","y");
D = filloutliers(D,"linear","OutlierLocations",outlierIndices,"DataVariables","y");
f05 = figure(5);
f05.Position = [0, 0, 600, 450];
grid on;
hold on;
p08 = plot(D.x, D.y, "linewidth", 1, "Color", [0, 0.4470, 0.7410]);
p09 = plot(Draw.x, Draw.y, "linewidth", 0.75, "Color", [0, 0.4470, 0.7410, 0.25]);
[~, maxIdx] = max(Draw.y);
p10 = plot(Draw.x(maxIdx), Draw.y(maxIdx), "o", ...
    "MarkerSize", 5, "MarkerEdgeColor", [0.8500, 0.3250, 0.0980]);
uistack(p08, "top");
uistack(p10, "top");
legend([p10, p08, p09], "Outlier Point", "Fixed Data", "Raw Data")
title("Outlier Data", "FontSize", 18, "FontWeight", "bold")
set(gca, "FontName", "Times New Roman", "FontSize", 12)
exportgraphics(gcf, "05_outlier_data.png", "Resolution", 600);
