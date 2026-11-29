clear
close all 
clc

    M   = 0.57;     % Cart mass                    [kg]
    rho = 0.36;     % Rod density                  [kg/m]
    l   = 0.64;     % Pendulum length              [m]
    g   = 9.81;     % Gravitational acceleration   [m/s^2]
    c   = 0.10;     % Cart viscous friction        [N*s/m]
    b   = 0.005;    % Pivot viscous friction       [N*m*s/rad]
    r   = 0.02;     % Wheel radius                 [m]
    kt  = 0.05;     % Motor torque constant        [N*m/A]
    d0  = 0.30;   
    I0 = rho * l;            % Rod total mass            [kg]
    I1 = rho * l^2 / 2;      % First mass moment         [kg*m]
    I2 = rho * l^3 / 3;      % Moment of inertia (pivot) [kg*m^2]
    alpha0 = d0 * l;         %     DA CONTROLLARE
    alpha1 = d0 * l^2 / 2;   %     DA CONTROLLARE
    g=9.81;

    D=(M+I0)*I2 - I1^2;
    a=(g*I1)/D;
    wp2=a*(M+I0);
    wp=sqrt(wp2);
    d_plot = [1 0 -(wp^2)];
    ft_plot = tf(1, d_plot);


%% FdT xd (corretto)
    %           mu_xd      (s-sqrt(eta_xd))*(s+sqrt(eta_xd))       mu_xd(s^2) - mu_xd * eta_xd
    %   G_xd =  ------  * ------------------------------------- =   --------------------------
    %             1        (s^2) * (s-wp)*(s+wp)                        s^4     -    s^2*(wp2)

    
    mu_xd = (alpha1*I1-alpha0*I2)/D;
    n_eta_xd = -1*(g*I1*alpha0);
    d_eta_xd = (alpha1*I1-alpha0*I2);
    eta_xd = (n_eta_xd/d_eta_xd);
    d_xd = [1 0 -(wp2) 0 0];
    n_xd = [mu_xd 0 -1*(mu_xd*eta_xd)];
    G_xd = tf(n_xd, d_xd);
    

    figure()   
        [p_xd, z_xd] = pzmap(G_xd);
        plot(real(p_xd), imag(p_xd), 'x', 'MarkerSize', 12, 'LineWidth', 2)
        hold on
        plot(real(z_xd), imag(z_xd), 'o', 'MarkerSize', 12, 'LineWidth', 2)
        grid on
        title('P/Z di G_{x-d}(s)');
        pzplot(G_xd);
        grid on
        title('P/Z di G_{x-d}(s)');
        legend('Zeri', 'Poli')

        %exportgraphics(gcf, 'P-Z G(xd).pdf', 'ContentType', 'vector')




    figure()
        bodeplot(G_xd);
        lines_ti = findall(gcf,'Type','line');
        set(lines_ti, 'LineWidth', 1.5)
        grid on
        title('G_{x-d}(s)');

        %exportgraphics(gcf, 'BODE G(xd).pdf', 'ContentType', 'vector')
       

%% FdT xi (corretto)

%           mu_xi      (s-sqrt(eta_xi))*(s+sqrt(eta_xi))       mu_xi(s^2) - mu_xi * eta_xi
%   G_xd =  ------  * ------------------------------------- =   --------------------------
%             1        (s^2) * (s-wp)*(s+wp)                        s^4     -    s^2*(wp^2)


    mu_xi = (kt*I2)/(D*r);
    eta_xi = g*(I1/I2);
    d_xi = [1 0 -1*(wp^2) 0 0];
    n_xi = [mu_xi 0 -1*(mu_xi*eta_xi)];
    G_xi = tf(n_xi, d_xi);
 
  
    figure()   
        [p_xi, z_xi] = pzmap(G_xi);
        plot(real(p_xi), imag(p_xi), 'x', 'MarkerSize', 12, 'LineWidth', 2)
        hold on
        plot(real(z_xi), imag(z_xi), 'o', 'MarkerSize', 12, 'LineWidth', 2)
        grid on
        title('P/Z di G_{x-d}(s)');
        pzplot(ft_plot)
        grid on
        title('P/Z di G_{x-i}(s)');
        legend('Zeri', 'Poli')

        %exportgraphics(gcf, 'P-Z G(xi).pdf', 'ContentType', 'vector')



%%
    figure()
        g_xi=bodeplot(G_xi);
        lines_xi = findall(gcf,'Type','line');
        set(lines_xi, 'LineWidth', 1.5)
        grid on
        title('G_{x-i}(s)');

        %exportgraphics(gcf, 'BODE G(xi).pdf', 'ContentType', 'vector')
        


%% FdT td (corretto)
    %           mu_td           1
    %   G_td =  ------  * --------------
    %             1        (s-wp)*(s+wp)

    
    mu_td = ((M+I0)*alpha1 - I1*alpha0)/D;
    d_td = [1 0 -1*(wp^2)];
    n_td = [mu_td];
    G_td = tf(n_td, d_td);
   
    figure()   
        [p_td, z_td] = pzmap(G_td);
        plot(real(p_td), imag(p_td), 'x', 'MarkerSize', 12, 'LineWidth', 2)
        hold on
        plot(real(z_td), imag(z_td), 'o', 'MarkerSize', 12, 'LineWidth', 2)
        grid on
        title('P/Z di G_{\theta-d}(s)');
        pzplot(G_td)
        grid on
        title('P/Z di G_{\theta-d}(s)');
        legend('Poli')

        %exportgraphics(gcf, 'P-Z G(td).pdf', 'ContentType', 'vector')

                
%%
    figure()
        
        bodeplot(G_td);
        lines_td = findall(gcf,'Type','line');
        set(lines_td, 'LineWidth', 1.5)
        grid on
        title('G_{\theta-d}(s)');

        %exportgraphics(gcf, 'BODE G(td).pdf', 'ContentType', 'vector')


%% FdT ti (corretto)
    %           mu_ti              1
    %   G_ti =  ------  * --------------------
    %             1           (s-wp)*(s+wp)

    mu_ti = (kt*I1)/(r*D);
    d_ti = [1 0 -1*(wp^2)];
    n_ti = [mu_ti];
    G_ti = tf(n_ti, d_ti);


    figure()   
        [p_ti z_ti] = pzmap(G_ti);
        plot(real(p_ti), imag(p_ti), 'x', 'MarkerSize', 12, 'LineWidth', 2)
        hold on
        plot(real(z_ti), imag(z_ti), 'o', 'MarkerSize', 12, 'LineWidth', 2)
        grid on
        title('P/Z di G_{\theta-i}(s)');
        pzplot(ft_plot)
        grid on
        title('P/Z di G_{\theta-i}(s)');
        legend('Poli')

        %exportgraphics(gcf, 'P-Z G(ti).pdf', 'ContentType', 'vector')

%%
    figure()
        
        bodeplot(G_ti);
        lines_ti = findall(gcf,'Type','line');
        set(lines_ti, 'LineWidth', 1.5)
        grid on
        title('G_{\theta-i}(s)');

        %exportgraphics(gcf, 'BODE G(ti).pdf', 'ContentType', 'vector')


%% OSSERVAZIONI
%   Tutte le G(s) sono INSTABILI per la presenza di un Polo Positivo, cioò
%   nonostante il sistema nella sua interezza riesce a smorzare pienamente
%   il movimento per forzanti ad alta frequenza (ma infatti per intabilità
%   questo non è garantito per moti liberi oppure 
   % pole_xi1 = wp
    % pole_xi2 = -wp
    % pole_xi3 = 0
    % pole_xi4 = 0
    % zero_xi1 = sqrt(eta_xi)
    % zero_xi2 = -sqrt(eta_xi)
    % 
    % pole_ti1 = wp
    % pole_ti2 = -wp

