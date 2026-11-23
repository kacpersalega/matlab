clear; clc; close all;

xx = linspace(0, 2*pi, 300);
yy_prawdziwe = sin(xx);

N = 8;
x = linspace(0, 2*pi, N);
y = sin(x);

yy_whit = whittaker(x, y, xx);
yy_1st = sklej1(x, y, xx);
yy_0st = sklej0(x, y, xx);

disp("blad max (whittaker): ");
disp(max(abs(yy_whit - yy_prawdziwe)))
disp("blad max (sklejane 1st): ");
disp(max(abs(yy_1st - yy_prawdziwe)))
disp("blad max (sklejane 0st): ");
disp(max(abs(yy_0st - yy_prawdziwe)))

figure;
plot(xx, yy_prawdziwe);
hold on;
plot(xx, yy_whit);
plot(xx, yy_1st);
plot(xx, yy_0st);
plot(x, y, 'ro');
grid on;
legend('sin(x)', 'whitaker', 'sklejane 1st', 'sklejane 0st', 'wezly');
title("Porownanie whitakera i splajnow")

% wnioski
% wszystkie 3 metody potrzebuja d = const (rownoodlegle x)
% 0st - daje funkcje nieciagla (bo ma nagle skoki miedzy wezlami)
% 1st - daje funkcje ciagla ale bez ciaglosci pochodnej 
% whittaker - daje krzywa w pelni ciagla / gladka
% dokladnosc rosnie wraz ze "zlozonoscia" B_k 