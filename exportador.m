%% Exportador MAT2CSV 
% Programa de Pós Graduação em Engenharia Elétrica e Telecomunicações
% LACOP - Laboratório de Comunicações Óticas - UFF & CEFET/RJ
% Doutorando : Márcio Alexandre Dias Garrido
% Data : 09/2023

clc;
clear;
% Nome do arquivo
arquivo = '1-FSO_T35_V20_06042022';

% Caminho completo para o arquivo
fullFilename_IN = fullfile('/Users/marciogarrido/MATLAB/projects/codes/analise_w/seek and tracking/National Adc/Dados/Com fluxo/Primeira série', [arquivo, '.mat']);

% Carregar o arquivo
load(fullFilename_IN);


% Obter o caminho do script atual
[currentPath,~,~] = fileparts(fullfile(mfilename('fullpath')));


% Definir o nome do arquivo
filename = [arquivo,'.csv'];

% Criar o caminho completo para o arquivo
fullFilename_OUT = fullfile(currentPath, filename);

% Gravar a timetable no arquivo
writetimetable(DADOS, fullFilename_OUT);
