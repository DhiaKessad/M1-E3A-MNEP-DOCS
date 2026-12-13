%close all
clear all

%% Paramètres de la simulation
longueur_onde_centrale=1.55e-6;
largeur_de_bande_simulee=20e-9;
resolution_simulation=0.001e-9;

%% Paramètres de la cavité
% coefficient de transmission (en champ) du coupleur 
L=70e-6 % longueur de la cavité


%% Simulation

lambda=(longueur_onde_centrale-largeur_de_bande_simulee/2:resolution_simulation:longueur_onde_centrale+largeur_de_bande_simulee/2);

transmission = cos(pi./lambda *(3 *L + 0.0001*0.004)).^2;

figure
plot(lambda,transmission, 'LineWidth',2)
xlabel('Longueur d onde')
ylabel('Transmission de la cavité')
set(gca,'LineWidth',1)
set(gca,'FontSize',16)


set(gca,'FontName','Arial')

