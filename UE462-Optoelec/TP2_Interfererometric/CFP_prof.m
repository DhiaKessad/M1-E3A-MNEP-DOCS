close all
clear all

%% Paramètres de la simulation
longueur_onde_centrale=1.55e-6;
largeur_de_bande_simulee=20e-9;
resolution_simulation=0.01e-9;

%% Paramètres de la cavité

R=0.9; % coefficient de réflexion des miroirs en intensité
L=50e-6; % longueur de la cavité
neff=3.00; % indice effectif dans la cavité
q = 0;
%% Simulation

lambda=(longueur_onde_centrale-largeur_de_bande_simulee/2:resolution_simulation:longueur_onde_centrale+largeur_de_bande_simulee/2);

s = exp(-q.*L);

T=1-R; % on considère des miroirs sans pertes

transmission = T.^2 .*s ./((1 - R .* s).^2 +4*R.*s*(sin(2*pi().*neff.*L./lambda).^2));

figure
plot(lambda,transmission, 'LineWidth',2)
xlabel('Longueur d onde')
ylabel('Transmission de la cavité')
title('0.5');
set(gca,'LineWidth',1)
set(gca,'FontSize',16)


set(gca,'FontName','Arial')

