%% Exportador MAT2CSV - Tréplica (ordenado + nome inteligente)

clc;
clear;

% Caminho do script
if isempty(mfilename)
    currentPath = pwd;
else
    currentPath = fileparts(mfilename('fullpath'));
end

% Caminho base relativo
basePath = fullfile(currentPath, '\Dados_Reais\Primeira');

% Entrada do usuário
treplica = input('Digite a tréplica (1, 2 ou 3): ', 's');

% Data do experimento
dataExp = '06042022';

% Listar arquivos
arquivos = dir(fullfile(basePath, '*.mat'));

% 🔥 ORDENAR POR DATA DE MODIFICAÇÃO (mais antigo → mais novo)
[~, idx] = sort([arquivos.datenum]);
arquivos = arquivos(idx);

% Loop
for i = 1:length(arquivos)
   
    nomeArquivo = arquivos(i).name;
   
    if startsWith(nomeArquivo, [treplica '-']) && ...
       contains(nomeArquivo, dataExp)
       
        fprintf('Processando: %s\n', nomeArquivo);
       
        fullFilename_IN = fullfile(basePath, nomeArquivo);
       
        % Carregar somente DADOS
        load(fullFilename_IN, 'DADOS');
       
        if ~exist('DADOS', 'var')
            warning('DADOS não encontrado em %s', nomeArquivo);
            continue;
        end
       
        % 🔥 EXTRAIR FASE DO NOME (ex: V0, V20...)
        tokens = regexp(nomeArquivo, '_(V\d+)_', 'tokens');
       
        if ~isempty(tokens)
            fase = tokens{1}{1};
        else
            fase = 'V_UNKNOWN';
        end
       
        % 🔥 GERAR TIMESTAMP ATUAL
        timestamp = datestr(now, 'yyyymmdd_HHMMSS');
       
        % 🔥 NOME DO CSV: FASE + DATA/HORA
        nomeCSV = [fase '_' timestamp '.csv'];
       
        % 🔥 SALVAR NO MESMO DIRETÓRIO DO SCRIPT (SEM COPIAR MAT)
        fullFilename_OUT = fullfile(currentPath, nomeCSV);
       
        writetimetable(DADOS, fullFilename_OUT);
       
        fprintf('Exportado: %s\n\n', nomeCSV);
       
        clear DADOS;
    end
end

disp('Processo finalizado!');