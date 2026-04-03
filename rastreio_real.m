%% Rastreio do feixe 
% Programa de Pós Graduação em Engenharia Elétrica e Telecomunicações
% LACOP - Laboratório de Comunicações Óticas - UFF
% Aluno : Márcio Alexandre Dias Garrido
% Data : Fev/2021
%% 
function []=tracking(vetor,vetorx,vetory,photox1,photox2,photox3,temperatura,anteparo)
%valida o comprimento do vetor
len=numel(vetor);
%vetor x
x=[];
%vetor y
y=[];
%vetor w
w=[];

%% 
for i=1:len
    aux_xxx=vetor{i}(1);
    aux_yyy=vetor{i}(2);
    aux_www=vetor{i}(3);
    x=[x,aux_xxx];
    y=[y,aux_yyy];
    w=[w,aux_www];
end
%% 
figure(1)
scatter(x,y,'b');
hold on 
plot(vetorx,vetory,'b');
axis([-anteparo anteparo -anteparo anteparo]);
photox1a=rectangle('Position',photox1,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on 
photox2a=rectangle('Position',photox2,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on 
photox3a=rectangle('Position',photox3,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on
grid on
xlabel('eixo X mm ');
ylabel('eixo Y mm');
title('\color{black}\bf Posicionamento do feixe ');
gravstr = sprintf('Trajeto rastreado com %.1f °C',temperatura);
legend(gravstr);
figure(2);
plot(x,y,'b');
hold on 
axis([-anteparo anteparo -anteparo anteparo]);
hold on
photo1x=rectangle('Position',photox1,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on 
photo2x=rectangle('Position',photox2,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on 
photo3x=rectangle('Position',photox3,'Curvature',[1 1],'FaceColor','red','EdgeColor','black');
hold on
grid on
xlabel('eixo X mm ');
ylabel('eixo Y mm');
title('Trajetória do sistemas de equações por onde o feixe passou');
end

