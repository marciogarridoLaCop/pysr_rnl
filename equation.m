%%  Sistemas de Equações
% Programa de Pós Graduação em Engenharia Elétrica e Telecomunicações
% LACOP - Laboratório de Comunicações Óticas - UFF
% Aluno : Márcio Alexandre Dias Garrido
% Data : Fev/2021
%% 
 function [solution,x0_novo] = equation(i,x0,x1,y1,x2,y2,x3,y3,pa1,pb2,pc3)
format long
solution={};

variantes=[x1,y1,x2,y2,x3,y3,pa1(i),pb2(i),pc3(i)];
f = @(x) resolve_sistema(x,variantes);
options = optimset('Display','off');
resp= fsolve(f,x0,options);
solution=[solution,resp];
solution=[resp];
x0_novo=resp;

    function F = resolve_sistema(x,variantes)
               
        F=[ (((x1-x(1))^2) + ((y1-x(2))^2) - ((x(3)^2)*(-log(pa1(i)))))
            (((x2-x(1))^2) + ((y2-x(2))^2) - ((x(3)^2)*(-log(pb2(i)))))
            (((x3-x(1))^2) + ((y3-x(2))^2) - ((x(3)^2)*(-log(pc3(i)))))];
    end

return 

end