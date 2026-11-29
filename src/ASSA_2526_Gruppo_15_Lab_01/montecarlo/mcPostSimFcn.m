function out = mcPostSimFcn(out, t_step)
% MCPOSTSIMFCN  PostSimFcn per la Monte Carlo: estrae le metriche e libera RAM.
%
%   Metriche attaccate alla SimulationOutput (campi dinamici):
%     T_settle      [s]   tempo di assestamento al 2% del picco (post-step).
%                         0  -> mai uscito dalla soglia,
%                         NaN -> non assestato entro tEnd.
%     overshoot_deg [deg] picco di |theta| post-step.
%     max_i         [A]   max |i| sull'intera simulazione.
%
%   t_step e' iniettato per closure da mcSetup, quindi niente evalin('base').
%
%   Tutti i bus pesanti vengono droppati con removeProperty, altrimenti
%   con N grande la RAM esplode (l'intero array di SimulationOutput resta
%   in memoria fino a fine parsim).

    busOut = get(out, 'SimOut_Bus');
    x3 = busOut.Sys_bus.xx.Data(:,3);   % angolo pendolo [rad]
    it = busOut.Reg_bus.i.Data(:,1);    % corrente       [A]
    t  = busOut.Sys_bus.xx.Time;

    idx_step = find(t >= t_step, 1);
    if isempty(idx_step); idx_step = 1; end
    x3_post = x3(idx_step:end);
    t_post  = t(idx_step:end);

    peak_dev = max(abs(x3_post));
    last_out = find(abs(x3_post) > 0.02*peak_dev, 1, 'last');
    if isempty(last_out)
        T_settle = 0;
    elseif last_out == numel(x3_post)
        T_settle = NaN;
    else
        T_settle = t_post(last_out) - t_step;
    end

    out.T_settle      = T_settle;
    out.overshoot_deg = rad2deg(peak_dev);
    out.max_i         = max(abs(it));

    % drop dei bus / log pesanti
    heavy = ["SimOut_Bus", "logsout", "tout", "yout", "xout"];
    for f = heavy
        if isprop(out, f)
            out = removeProperty(out, f);
        end
    end
end
