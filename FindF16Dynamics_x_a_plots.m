%% Set Parameter
x_a1 = 0;
x_a2 = 5;
x_a3 = 5.9;
x_a4 = 6;
x_a5 = 7;
x_a6 = 15;

%% Trim aircraft to desired altitude and velocity
global fi_flag_Simulink

newline = sprintf('\n');

altitude = input('Enter the altitude for the simulation (ft)  :  ');
velocity = input('Enter the velocity for the simulation (ft/s):  ');

FC_flag = 1; % Trim for steady wings-level flight

1500%% Initial guess for trim
15%%
thrust = 5000;          % thrust, lbs
elevator = -0.09;       % elevator, degrees
alpha = 8.49;              % AOA, degrees
rudder = -0.01;             % rudder angle, degrees
aileron = 0.01;            % aileron, degrees

%% x_a1 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a1')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H1 = all_tf(19,2);

%% x_a2 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a2')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H2 = all_tf(19,2);

%% x_a3 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a3')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H3 = all_tf(19,2);

%% x_a4 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a4')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H4 = all_tf(19,2);

%% x_a5 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a5')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H5 = all_tf(19,2);

%% x_a6 - Find trim for lofi model at desired altitude and velocity

set_param('LIN_F16Block/x_a','Value','x_a6')

disp('Trimming Low Fidelity Model:');
fi_flag_Simulink = 0;
[trim_state_lo, trim_thrust_lo, trim_control_lo, dLEF, xu_lo] = trim_F16(thrust, elevator, alpha, aileron, rudder, velocity, altitude, FC_flag);

%% Find the state space model for the lofi model at the desired alt and vel.

trim_state_lin = trim_state_lo; trim_thrust_lin = trim_thrust_lo; trim_control_lin = trim_control_lo;
operating_point = operpoint('LIN_F16Block'); % retrieves initial conditions from integrators
operating_point.Inputs(1).u = trim_thrust_lin; operating_point.Inputs(2).u = trim_control_lin(1);
operating_point.Inputs(3).u = trim_control_lin(2); operating_point.Inputs(4).u = trim_control_lin(3);

SS_lo = linearize('LIN_F16Block');

%% Calculate and Store delta_e - a_n Step Response

all_tf = minreal(tf(SS_lo));
H6 = all_tf(19,2);
set_param('LIN_F16Block/x_a','Value','0')

%% Step Response

[s1, t1] = step(-H1,0:0.0001:0.04);
[s2, t2] = step(-H2,0:0.0001:0.04);
[s3, t3] = step(-H3,0:0.0001:0.04);
[s4, t4] = step(-H4,0:0.0001:0.04);
[s5, t5] = step(-H5,0:0.0001:0.04);
[s6, t6] = step(-H6,0:0.0001:0.04);

%% Plot Everything
figure(1)
hold on
plot(t1,s1)
plot(t2,s2)
plot(t3,s3)
plot(t4,s4)
plot(t5,s5)
plot(t6,s6)
hold off

title('Initial Normal Acceleration Responses to Negative Step Elevator Command')
xlabel('Time [s]')
ylabel('Amplitude')

grid on
legend('x_a = 0 ft', 'x_a = 5 ft', 'x_a = 5.9 ft', 'x_a = 6 ft', 'x_a = 7 ft', 'x_a = 15 ft')

%%
figure(2)

[s1,t1] = step(-H1,0:0.001:2.5);

plot(t1,s1)
grid on

title('Normal Acceleration Response to Negative Step Elevator Command')
xlabel('Time [s]')
ylabel('Amplitude')
