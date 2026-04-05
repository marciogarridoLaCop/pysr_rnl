


%% Exportador MAT2CSV - CONSOLIDADO (ORDENAÇÃO EXPERIMENTAL)

clc;
clear;

% Caminho do script
if isempty(mfilename)
    currentPath = pwd;
else
    currentPath = fileparts(mfilename('fullpath'));
end

% Caminho base
basePath = fullfile(currentPath, 'Dados_Reais/Primeira');

% Entrada do usuário
treplica = strtrim(input('Digite a tréplica (1, 2 ou 3): ', 's'));
modo = strtrim(input('Deseja processar (1) todos os arquivos ou (2) apenas o primeiro? ', 's'));

% Data do experimento
dataExp = '06042022';

% Listar arquivos
arquivos = dir(fullfile(basePath, '*.mat'));

%% 🔥 ORDENAÇÃO CORRETA (T + ORDEM DAS FASES)

tempVals = zeros(length(arquivos),1);
faseOrder = zeros(length(arquivos),1);

% Ordem real das fases do experimento
ordemFases = [6 10 12 16 20];

for i = 1:length(arquivos)
    
    nome = arquivos(i).name;
    
    % Extrair temperatura (Txx)
    t = regexp(nome, 'T(\d+)', 'tokens');
    if ~isempty(t)
        tempVals(i) = str2double(t{1}{1});
    else
        tempVals(i) = Inf;
    end
    
    % Extrair fase (Vxx)
    v = regexp(nome, 'V(\d+)', 'tokens');
    if ~isempty(v)
        fase = str2double(v{1}{1});
        
        % Mapear para ordem correta
        pos = find(ordemFases == fase);
        
        if ~isempty(pos)
            faseOrder(i) = pos;
        else
            faseOrder(i) = Inf;
        end
    else
        faseOrder(i) = Inf;
    end
end

% Ordenar
[~, idx] = sortrows([tempVals, faseOrder]);
arquivos = arquivos(idx);

%% 🔥 CONSOLIDAÇÃO

DADOS_CONSOLIDADOS = timetable();

for i = 1:length(arquivos)
    
    nomeArquivo = arquivos(i).name;
    
    if startsWith(nomeArquivo, [treplica '-']) && ...
       contains(nomeArquivo, dataExp)

        fprintf('Processando: %s\n', nomeArquivo);

        fullFilename_IN = fullfile(basePath, nomeArquivo);
        
        load(fullFilename_IN, 'DADOS');
        
        if ~exist('DADOS', 'var')
            warning('DADOS não encontrado em %s', nomeArquivo);
            continue;
        end
        
        % Extrair fase
        tokens = regexp(nomeArquivo, '_(V\d+)_', 'tokens');
        
        if ~isempty(tokens)
            faseStr = tokens{1}{1};
        else
            faseStr = 'V_UNKNOWN';
        end
        
        % Adicionar metadados
        DADOS.Fase = repmat({faseStr}, height(DADOS), 1);
        DADOS.Arquivo = repmat({nomeArquivo}, height(DADOS), 1);
        
        % Concatenar
        DADOS_CONSOLIDADOS = [DADOS_CONSOLIDADOS; DADOS];
        
        clear DADOS;

        % Parar se for apenas o primeiro
        if strcmp(modo, '2')
            disp('Modo "apenas o primeiro" selecionado. Encerrando...');
            break;
        end
    end
end

%% 🔥 VALIDAÇÃO FINAL

if isempty(DADOS_CONSOLIDADOS)
    error('Nenhum dado foi carregado. Verifique filtros.');
end

%% 🔥 EXPORTAÇÃO

timestamp = datestr(now, 'yyyymmdd_HHMMSS');
nomeCSV = ['CONSOLIDADO_T' treplica '_' timestamp '.csv'];

fullFilename_OUT = fullfile(currentPath, nomeCSV);

writetimetable(DADOS_CONSOLIDADOS, fullFilename_OUT);

disp('Arquivo consolidado gerado com sucesso!');
fprintf('Arquivo: %s\n', nomeCSV);