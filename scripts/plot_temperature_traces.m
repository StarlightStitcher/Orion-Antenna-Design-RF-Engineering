% Plot the two fiber-optic temperature channels from the RF chamber experiment.
% Input CSV files are expected to contain Excel day-fraction time in column 1
% and temperature in column 2.

data1 = readmatrix('Temp_V_Time_1.csv');
time1_sec = data1(:,1) * 86400;
temp1 = data1(:,2);

data2 = readmatrix('Temp_V_Time_2.csv');
time2_sec = data2(:,1) * 86400;
temp2 = data2(:,2);

figure;
plot(time1_sec, temp1, 'LineWidth', 2);
hold on;
plot(time2_sec, temp2, 'LineWidth', 2);
title('Temperature vs. Time of Fiber-Optic Telemetry Sensors');
xlabel('Time (seconds)');
ylabel('Temperature');
legend('Channel 1', 'Channel 2', 'Location', 'best');
grid on;
