clc
clear
close all

%Time & Speed Data
time = (0:.1:30);  %Seconds
speed = 2*time - 0.03*time.^2 ; % m/s
speed(speed < 0) = 0 ;

%Speed plot
figure
plot(time,speed, 'LineWidth' , 1.5)
grid on
xlabel('Time[s]')
ylabel('Speed [m/s]')
title('Vehicle Speed vs Time')

%Acceleration Calculation
dt = diff(time);
dv = diff(speed);

accel= dv./dt;
time_accel= time(1:end-1);

figure 
plot(time_accel, accel, 'LineWidth', 1.5)
grid on
xlabel('Time[s]')
ylabel('Acceleration [m/s^2]')
title('Longitudinal Acceleration')

%Acceleration Filtering
accel_smooth= lowpass(accel, 2, 1/mean(dt));

figure 
plot(time_accel, accel, '--')
hold on
plot(time_accel, accel_smooth, 'LineWidth', 2)
grid on
legend('Raw', 'Filtred')
title('Acceleration Filtering')

max_accel= max(accel_smooth);
min_accel= min(accel_smooth);
