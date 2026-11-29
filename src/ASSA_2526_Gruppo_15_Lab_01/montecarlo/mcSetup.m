function [mcModels, KP, KI, KD] = mcSetup(simIn, SimInp, kp, ki, kd, t_step_metric)
% MCSETUP  Costruisce un array di SimulationInput sulla griglia completa
%          kp x ki x kd (nkp*nki*nkd combinazioni).
%
%   mcModels(i) ha Kp = KP(i), Ki = KI(i), Kd = KD(i), e SimInp passato
%   come unica variabile non-gain. PostSimFcn cattura t_step_metric.
%
%   Usage:
%       [mcModels, KP, KI, KD] = mcSetup(simIn, SimInp, kp, ki, kd, t_step);
%       results = parsim(mcModels, 'UseFastRestart','on', 'ShowProgress','on');
%       tab     = mcCollect(results, KP, KI, KD);

    kp = kp(:); ki = ki(:); kd = kd(:);

    [KP, KI, KD] = ndgrid(kp, ki, kd);
    KP = KP(:); KI = KI(:); KD = KD(:);
    N  = numel(KP);

    if isempty(gcp('nocreate')); parpool; end

    simIn = simIn.setPostSimFcn(@(out) mcPostSimFcn(out, t_step_metric));
    simIn = simIn.setVariable('SimInp', SimInp);

    % Bus objects creati da SimInp_Initializer (Simulink.Bus.cellToObject)
    % vivono nel base workspace come variabili a se: senza di loro il modello
    % non genera il bus di output (es. SimOut_Bus).
    names = evalin('base', 'who');
    for k = 1:numel(names)
        v = evalin('base', names{k});
        if isa(v, 'Simulink.Bus')
            simIn = simIn.setVariable(names{k}, v);
        end
    end

    mcModels(N,1) = simIn;
    for i = 1:N
        mcModels(i) = simIn ...
            .setVariable('Kp', KP(i)) ...
            .setVariable('Ki', KI(i)) ...
            .setVariable('Kd', KD(i));
    end
end
