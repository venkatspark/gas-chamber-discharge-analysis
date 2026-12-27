%Constants
gamma = 1.4; R = 296.8; Cd = 0.95;
d = 0.009; A = pi/4*d^2;
V = 0.1; %Assumed value (in m^3)

%Tank Initial conditions
P0 = 300e5; T0 = 300; Patm = 1e5;
m0 = (P0*V)/(R*T0);
Pcrit = Patm*((1+gamma)/2)^(gamma/(gamma-1));


%% Solve ODE
tspan = [0, 1000];       % Time range (seconds)
y0    = [P0; T0];        % Initial conditions

options = odeset('RelTol', 1e-6, 'AbsTol', 1e-8, 'Events', @(t,y) stopEvent(t, y, Patm));

[t, y] = ode45(@(t,y) tankODE(t, y, gamma, R, V, Cd, A, Pcrit, Patm), tspan, y0, options);

P = y(:, 1);
T = y(:, 2);

%% Plot Results
figure;

yyaxis left
plot(t, P/1e5, 'b', 'LineWidth', 1.5);
ylabel('Pressure (bar)');

yyaxis right
plot(t, T, 'r', 'LineWidth', 1.5);
ylabel('Temperature (K)');

xlabel('Time (s)');
title('Tank Pressure and Temperature vs Time');
legend('Pressure', 'Temperature');
grid on;


%ode45 input function
function dydt = tankODE(~, y, gamma, R, V, Cd, A, Pcrit, Patm) %~ used because t isn't used inside the function
    P = y(1);
    T = y(2);
    m = (P*V) / (R*T);

    if P >= Pcrit %choked flow
        C = (2/(gamma+1))^((gamma+1)/(2*(gamma-1)));
        mdot = Cd*A*sqrt(gamma/(R*T))*P*C;
    else %unchoked flow
        Ma = sqrt(2*((Patm/P)^((gamma-1)/gamma)-1)/(gamma-1));
        C = 1/(1+(gamma-1)*Ma^2/2)^((gamma+1)/(2*(gamma-1)));
        mdot = Cd*A*sqrt(gamma/(R*T))*P*Ma*C;
    end
    % ODEs
    dPdt = -(gamma*R*T/V)*mdot;
    dTdt = -(gamma-1)*(mdot/m)*T;
    
    dydt = [dPdt; dTdt];
end

%critical pressure check
function [value, isterminal, direction] = stopEvent(~, y, Patm)
    value      = y(1) - Patm;    % Stop when P = Patm
    isterminal = 1;              % Stop the integration
    direction  = -1;             % Pressure is decreasing
end