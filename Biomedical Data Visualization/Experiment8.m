
%% EXPERIMENT 8 - BIOMEDICAL DATA VISUALIZATION
clear; close all; clc;

%% INPUT
% Replace the following teaching data with a faculty dataset if required.

rng(10);
t=0:0.1:60;

heartRate=72+4*sin(2*pi*0.03*t)+randn(size(t));
SpO2=97+0.5*sin(2*pi*0.01*t)+0.2*randn(size(t));
temperature=36.8+0.15*sin(2*pi*0.008*t)+...
    0.05*randn(size(t));

%% 1. HEART RATE TIME SERIES
figure('Name','Heart Rate');
plot(t,heartRate,'LineWidth',1.1);
grid on;
xlabel('Time (s)');
ylabel('Heart rate (bpm)');
title('Heart Rate Time Series');

%% 2. HEART RATE AND SpO2
figure('Name','HR and SpO2');

yyaxis left;
plot(t,heartRate,'LineWidth',1.1);
ylabel('Heart rate (bpm)');

yyaxis right;
plot(t,SpO2,'LineWidth',1.1);
ylabel('SpO2 (%)');

xlabel('Time (s)');
grid on;
title('Heart Rate and SpO2');

%% 3. HISTOGRAM
figure('Name','Heart Rate Histogram');
histogram(heartRate,15);
grid on;
xlabel('Heart rate (bpm)');
ylabel('Frequency');
title('Heart Rate Distribution');

%% 4. BOXPLOT
figure('Name','Biomedical Boxplot');
boxplot([heartRate(:),SpO2(:),temperature(:)],...
    'Labels',{'Heart Rate','SpO2','Temperature'});
grid on;
title('Biomedical Measurement Distributions');

%% 5. SCATTER PLOT
figure('Name','HR vs SpO2');
scatter(heartRate,SpO2,25,'filled');
grid on;
xlabel('Heart rate (bpm)');
ylabel('SpO2 (%)');
title('Heart Rate versus SpO2');

%% 6. NUMERICAL SUMMARY
R=corrcoef(heartRate,SpO2);

fprintf('\n===== VISUALIZATION OBSERVATIONS =====\n');
fprintf('Mean heart rate = %.2f bpm\n',mean(heartRate));
fprintf('SD heart rate = %.2f bpm\n',std(heartRate));
fprintf('Mean SpO2 = %.2f %%\n',mean(SpO2));
fprintf('Minimum SpO2 = %.2f %%\n',min(SpO2));
fprintf('Correlation coefficient = %.3f\n',R(1,2));
