clear; clc;

syms s;syms I_1;
syms g; syms M_tot;
syms q_m; syms I_2; syms q_0; syms q_1; syms q_0;
syms D;
A = [s -1 0 0; 0 s -g*I_1/D*I_1 0; 0 0 s -1; 0 0 -g*I_1/D*M_tot s];
sA = inv(A)
B = 1/D*[0 0; q_m*I_2 q_0*I_2-q_1*I_1; 0 0; q_m*I_1 M_tot*q_1-I_1*q_0];
C = [1 0 0 0; 0 0 1 0];

G = C*sA*B;
simplify(G)


% syms s;syms I_1;
% syms g; syms M_tot;
% syms q_m; syms I_2; syms q_0; syms q_1; syms q_0;
% A = [s -1 0 0; 0 s -g*I_1/(M_tot*I_2 - I_1^2)*I_1 0; 0 0 s -1; 0 0 -g*I_1/(M_tot*I_2 - I_1^2)*M_tot s];
% sA = inv(A)
% B = 1/(M_tot*I_2 - I_1^2)*[0 0; q_m*I_2 q_0*I_2-q_1*I_1; 0 0; q_m*I_1 M_tot*q_1-I_1*q_0];
% C = [1 0 0 0; 0 0 1 0];
% 
% G = C*sA*B;
% simplify(G)