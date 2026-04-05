% Cálculo CN2
% Programa de Pós Graduação em Engenharia Elétrica e Telecomunicações
% LACOP - Laboratório de Comunicações Óticas - UFF
% Aluno : Márcio Alexandre Dias Garrido
% Data : Outubro/2023
clear;
clc;
format short
%% Variaveis Globais
global x1 y1 p1 x2 y2  x3 y3 p3;
resposta={};
vetorx=[];
vetory=[];
%% Parametros de inicialização
DadosTable = readtable('1-FSO_T28_V6_06042022.csv');
Dados = DadosTable{:, 2:end};  % Ignorando a primeira coluna (Time)

% Parâmetros
Cp = 1013;       % Calor específico do ar [J/kg oC]
Cpm = 29.30;     % Calor específico do ar - molar [J/mol oC]
Ro = 1.146;      % Densidade do ar [kg/m²]
Lc = 0.155;      % Diâmetro da placa [m]
Vcf = 1.64E-5;   % Coeficiente de viscosidade cinemática do ar [m²/s]
Dh = 2.67E-2;    % Difusividade térmica [W/m K]

nrows = size(Dados, 1);
j = 0;
DadosF = [];

% Filtrar os valores negativos do vento
for i = 2:nrows
    if Dados(i,7) > 0
        j = j + 1;
        DadosF(j,1) = Dados(i,1);
        DadosF(j,2) = Dados(i,2);
        DadosF(j,3) = Dados(i,3);
        DadosF(j,4) = Dados(i,4);
        DadosF(j,5) = Dados(i,5);
        DadosF(j,6) = Dados(i,6);
        DadosF(j,7) = Dados(i,7);
       
    end
end
%nrows2 = size(DadosF, 1)/1000;
Tm_low = mean(DadosF(:,5));                      % Temperatura média nível inferior [oC]
Tm_up = mean(DadosF(:,6));                       % Temperatura média nível superior [oC]
Um = mean(DadosF(:,7));                          % Velocidade média do escoamento [m/s]

wc = 0.81 * Lc;                                  % Dimensão característica



metro=10^-3;
distancia_sensores=100*metro;
K=273.15; 
L=1.8;  
Anteparo=250*metro;
a=Anteparo;
b=Tm_up;
R=(distancia_sensores);
W=20*metro;
rc2=0;
x1= 12.*metro; y1=-8.1*metro;
x2=-0*metro; y2=14.2*metro;
x3=-11.9*metro; y3=-8*metro;
diametro_detector=2*metro;
photo1 = [x1-(diametro_detector/2) y1-(diametro_detector/2) diametro_detector diametro_detector];
photo2 = [x2-(diametro_detector/2) y2-(diametro_detector/2) diametro_detector diametro_detector];
photo3 = [x3-(diametro_detector/2) y3-(diametro_detector/2) diametro_detector diametro_detector];
%% Coleta de dados

%T2 = DadosF(:,5) + K;% senssor inferior
%T1 = DadosF(:,6) +K; % sensor superior
x0=[0.002 0.002 W];% Arbitrado posição inicial
pc=max(DadosF(:,4));

%Pico máximo de tensão do valor do detector central
tic
% 
for i=1:length(DadosF)

    p_1(:,i)=DadosF(i,1)/pc;
    p_2(:,i)=DadosF(i,2)/pc;
    p_3(:,i)=DadosF(i,3)/pc;
    pc=DadosF(i,4);
    p1=DadosF(i,1)/pc;
    p2=DadosF(i,2)/pc;
    p3=DadosF(i,3)/pc;
    xyw(i,:)= nlinearsystem(x0,x1,y1,x2,y2,x3,y3,p1,p2,p3);
    x0 = xyw(i,:);
    x0(1,3)=2.*xyw(i,3);  
    xyw(i,3)= 2.*xyw(i,3);% atualizado o x0 com a partir das equações 
    rc(i) = sqrt(xyw(i,1)^2+xyw(i,2)^2);
end

wcalculado=mean(xyw(:,3))/metro;
toc
% save('dadox', 'DADOS', 'xyw', 'rc')
tinf=round(DadosF(:,6),0);


% Convecção Forçada (Campbell e Norman 1997)
rh_cf_cn = 7.4 * sqrt(wc / Um);                  % Resistência ao transporte de calor convecção forçada [s/m]
H_cf_cn = Cpm * (Tm_up - Tm_low) / rh_cf_cn;     % Fluxo de calor sensível [W/m²]

% Convecção Forçada (Monteith and Unsworth 1990)
Re = (Um * Lc) / Vcf;                            % Número de Reynolds

if Re > 2E4
    Nu = 0.032 * Re^0.8;
else
    Nu = 0.60 * Re^0.5;
end

rh_cf_mu = (Ro * Cp / Dh) * (Lc / Nu);
H_cf_mu = Ro * Cp * (Tm_up - Tm_low) / rh_cf_mu;


% Variância do rc, rc máximo, rc mínimo e rc médio, Fluxo de Calor sensíve

RC_variancia=var(rc);
RC_maximo=max(rc);
RC_minimo=min(rc);
RC_medio=mean(rc);
Fluxo_calor_sensivel_Metodo_CN=H_cf_cn;
Fluxo_calor_sensivel_Metodo_MU=H_cf_mu;
Temperatura_media=mean(tinf);
Velocidade_Media=mean(DadosF(:,7));
%timeInSeconds = linspace(0, 120, length(rc));


% 
% 
% %% 
%timeInSeconds = linspace(0, 120, length(rc));
% % figure('Name','Variação RC para temperatura ambiente)','NumberTitle','off');
% % subplot(2,1,1)
% % plot(timeInSeconds,rc)
% % xlabel('Tempo decorrido da coleta (s)');
% % ylabel('(rc)');
% % grid on
% % legend("rc");
% % title('Variação RC para temperatura ambiente')
% % box on
% % ax=gca;
% % ax.YAxis.LineWidth = 1.4;
% % ax.XAxis.LineWidth = 1.4;
% % hold on;
% % grid on;
% 
% %print(gcf, 'NomeDoArquivoExportado.png', '-dpng', '-r700');
% 
% 
% 
% 
% 
% % for x_variante=1:numel(10000) %% Varredura do Array
% %      [solution,x0_novo]= equation(x_variante,x0,x1/metro,y1/metro,x2/metro,y2/metro,x3/metro,y3/metro,p_1,p_2,p_3);
% %      x0=x0_novo;
% %      resposta=[resposta,solution];
% %   end
% %  rastreio_real(resposta,vetorx,vetory,photo1/metro,photo2/metro,photo3/metro,mean(round(DadosF(:,4),0)),Anteparo/metro);
% %  trackingxtemp(resposta,vetorx,vetory,photo1,photo2,photo3,DadosF(:,6),DadosF(:,5));
% % 
% 
% %% Ajuste de amostras para período em minutos
%time=nrows2;%tempo de coleta em segundos
%T=time/length(rc);  %tempo por amostra
% % Cálculo a cada intervalo de tempo %
%interval=1; %% Frequencia de leitura
%interval_cn=round(interval/T); %%nr de amostras
% % t1 = datetime(2021,12,4,13,00,00); %% data/hora do experimento
% % s= seconds(T*(1:length(rc)));
% % a=seconds(T*(1:length(rc)));
% % hora=t1+s;
% % hora.Format='ss';
% % s.Format = 'hh:mm';
% %% Loop do CN2 (Pela triangulação)
% for aux=1:round(length(rc)/interval_cn)
%     
%     if aux<round(length(rc)/interval_cn)
%       variancia=var(rc(1+(aux-1)*interval_cn:aux*interval_cn));    
%         
%     else
%        variancia=var(rc(1+(aux-1)*interval_cn:length(rc)));
%         
%     end
%      Cn2(aux)=variancia/(2.42*W^(-1/3)*L^3);
%      mediaCn2=mean(Cn2);
% end  
% 
% %% Loop do CT2 (Diferencia de temperatura)
% for aux=1:round(length(rc)/interval_cn)
%     
%     if aux<round(length(rc)/interval_cn)
%         media_amostrasT2=mean(T2(1+(aux-1)*interval_cn:aux*interval_cn));
%         media_amostrasT1=mean(T1(1+(aux-1)*interval_cn:aux*interval_cn));
%         DiferencialTemp=(media_amostrasT2-media_amostrasT1)^2;
%     else
%         media_amostrasT2=mean(T2(1+(aux-1)*interval_cn:length(rc)));
%         media_amostrasT1=mean(T1(1+(aux-1)*interval_cn:length(rc)));
%         DiferencialTemp=(media_amostrasT2-media_amostrasT1)^2;
%     end
%     
%     Ct2(aux)= sqrt(DiferencialTemp*R^(-1/3)); 
% end
% 
% %% CN2 por CT2
% 
% for aux=1:round(length(rc)/interval_cn)
%     
%     if aux<round(length(rc)/interval_cn)
%         temperatura=mean(T2(1+(aux-1)*interval_cn:aux*interval_cn));        
%     else
%         temperatura=mean(T2(1+(aux-1)*interval_cn:length(rc))); 
%         
%     end
%     constante=79*10^-6;
%     pressao=1013.25;
%     Cn2_Ct2(aux)=(constante*(pressao/temperatura^2))^2*Ct2(aux);
%     
% end
% 
% 
