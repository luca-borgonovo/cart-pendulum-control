function mcSetupFcn()
% MCSETUPFCN  SetupFcn lato worker per la Monte Carlo.
%
%   Eseguita UNA volta per worker da parsim. Carica lo snapshot prodotto da
%   mcSetup e ricostruisce nel base workspace del worker tutte le variabili
%   che il modello Simulink risolve da li (IPend, Ipend, x0, dist_ts, ref_ts,
%   bus objects, matrici linearizzate, ...). I gain Kp/Ki/Kd NON vengono
%   messi qui: sono attaccati per-run via setVariable in mcSetup, quindi
%   sovrascrivono il base workspace nella risoluzione di Simulink.
%
%   Stessa funzione passa anche t_step_metric al base (lo legge mcPostSimFcn).

    cfgFile = fullfile(tempdir, 'mc_config.mat');
    cfg = load(cfgFile);

    assignin('base', 't_step_metric', cfg.t_step_metric);

    fields = fieldnames(cfg.base);
    for k = 1:numel(fields)
        assignin('base', fields{k}, cfg.base.(fields{k}));
    end

    warning('off');
end
