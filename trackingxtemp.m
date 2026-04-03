%% Rastreio do feixe 
% Programa de Pós Graduação em Engenharia Elétrica e Telecomunicações
% LACOP - Laboratório de Comunicações Óticas - UFF
% Aluno : Márcio Alexandre Dias Garrido
% Data : Fev/2021
%% 
function []=tracking(vetor,vetorx,vetory,photox1,photox2,photox3,temperatura_inf,temperatura_sup)
%valida o comprimento do vetor
len=numel(vetor);
%vetor x
xt=[];
%vetor y
yt=[];
%vetor w
wt=[];
ti=[];
ts=[];
a=round(temperatura_inf);
b=round(temperatura_sup);
temp_inferior=round(temperatura_inf);
temp_superior=round(temperatura_sup);
temp_superior(b==min(b)) = [round(mean(b))];
temp_superior(temp_superior==min(temp_superior)) = [round(mean(b))];
temp_superior(temp_superior==max(temp_superior)) = [round(mean(b))];
temp_inferior(temp_inferior==min(temp_inferior)) = [round(mean(a))];
temp_inferior(temp_inferior==min(temp_inferior)) = [round(mean(a))];

%% 
for i=1:len
    aux_xxx=vetor{i}(1);
    aux_yyy=vetor{i}(2);
    aux_www=vetor{i}(3);
    aux_ti=temp_inferior(i);
    aux_ts=temp_superior(i);
    xt=[xt,aux_xxx];
    yt=[yt,aux_yyy];
    wt=[wt,aux_www];
    ti=[ti,aux_ti];
    ts=[ts,aux_ts];
end
%% 
figure(3)
scatter(xt,yt,'r')
hold on 
grid on
xlabel('amostras');
plot(temp_inferior,'DisplayName','Temperatura inferior','Color','b');
hold on;
plot(temp_superior,'DisplayName','Temperatura Superior','Color','r');
grid on;
hold on;
xlim([0 10645]);
% ylabel('eixo Y mm');
% title('\color{black}\bf Posicionamento do feixe ');
% gravstr = sprintf('Trajeto rastreado com %.1f °C',temperatura);
% legend(gravstr);

end

