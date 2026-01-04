clc
clear
close all

%Data
thisFile= mfilename('fullpath');
srcDir= fileparts(thisFile);
projectRoot= fileparts(srcDir);
dataFile= fullfile(projectRoot, 'data', 'data.csv');
data= readtable(dataFile);
time= data.time;
speed= data.speed;

%Acceleration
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

%Physical Model
m= 800; %kg
F_engine= 4000; %N
rho= 1.2; %air density 
Cda= 0.9; %Cd*Area

t_model= time;
v_model= zeros(size(t_model));
dt= mean(diff(t_model));

for i= 1:length(t_model)-1
    Drag= 0.5* rho* Cda* v_model(i)^2;
    a= (F_engine-Drag)/m;
    v_model(i+1)= v_model(i) + a*dt;
end

%Comparison  
figure 
plot(time, speed, 'o', 'LineWidth', 1.5)
hold on
plot(t_model, v_model, 'LineWidth', 2)
grid on
legend('Measured Data',  'Physical Model')
xlabel('Time[s]')
ylabel('Speed [m/s]')
title('Data vs Physical Model')