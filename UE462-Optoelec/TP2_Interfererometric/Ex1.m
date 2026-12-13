
R = 0.95;
L = 50 * 1e-6;
n = 3;
alpha = [0 500];  % Propagation loss coefficient (1/m)

lambda = linspace(1500, 1600, 1000)' * 1e-9;
lambdaNm = lambda * 1e9;

%% WITHOUT LOSSES
% F = 4 .* R ./ (1 - R).^2;
% transmission = 1 ./ (1 + F .* sin(2 * pi * n * L ./ lambda).^2);

%% WITH LOSSES
h = R .* exp(- L .* alpha);

F_loss = 4 .* h ./ (1 - h).^2;

Tmax = (1 - R).^2 * exp(- L .* alpha) ./ (1 - h).^2;

transmission_loss = Tmax ./ (1 + F_loss .* sin(2 * pi * n * L ./ lambda).^2);

%% PLOT
figure
plot(lambdaNm, transmission_loss, 'LineWidth', 1.5)
grid on
xlabel('\lambda (nm)')
ylabel('Transmission')
legend('alpha = 0', 'alpha = 500', 'Location', 'best')
title('Fabry-Perot Transmission, R = 0.95')
ylim([0 1])
