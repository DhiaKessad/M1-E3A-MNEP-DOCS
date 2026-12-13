%close all
clear all

%% Paramètres de la simulation
longueur_onde_centrale=1.55e-6;
largeur_de_bande_simulee=10e-9;
resolution_simulation=0.001e-9;

%% Paramètres de la cavité
 % coefficient de transmission (en champ) du coupleur 
L=400e-6 % longueur de la cavité
neff=3.002 % indice effectif dans la cavité
pertes=1 % en db/cm


%% Simulation

lambda=(longueur_onde_centrale-largeur_de_bande_simulee/2:resolution_simulation:longueur_onde_centrale+largeur_de_bande_simulee/2);
alpha=pertes./4.34*100; % alpha en m-1

a=exp(-alpha/2*L);
r= 0.8
phi=2*pi./lambda.*neff*L;

transmission = (a.^2-2*r*a*cos(phi)+r^2)./(1-2*a*r*cos(phi)+(r*a).^2);

figure
plot(lambda,transmission, 'LineWidth',2)
xlabel('Longueur d onde')
ylabel('Transmission de la cavité')
set(gca,'LineWidth',1)
set(gca,'FontSize',16)


set(gca,'FontName','Arial')

