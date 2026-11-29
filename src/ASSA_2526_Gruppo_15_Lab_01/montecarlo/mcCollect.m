function tab = mcCollect(results, KP, KI, KD)
% MCCOLLECT  Aggrega i risultati di parsim in una table.
%
%   results    - array di Simulink.SimulationOutput restituito da parsim
%   KP, KI, KD - vettori colonna lunghi N (gli stessi restituiti da mcSetup)
%
%   tab columns: Kp, Ki, Kd, T_settle, overshoot_deg, max_i, errMsg

    N = numel(results);
    KP = KP(:); KI = KI(:); KD = KD(:);

    T_settle      = nan(N,1);
    overshoot_deg = nan(N,1);
    max_i         = nan(N,1);
    errMsg        = strings(N,1);

    for i = 1:N
        r = results(i);
        if ~isempty(r.ErrorMessage)
            errMsg(i) = string(r.ErrorMessage);
            continue;
        end
        if isprop(r, 'T_settle');      T_settle(i)      = r.T_settle;      end
        if isprop(r, 'overshoot_deg'); overshoot_deg(i) = r.overshoot_deg; end
        if isprop(r, 'max_i');         max_i(i)         = r.max_i;         end
    end

    tab = table(KP, KI, KD, T_settle, overshoot_deg, max_i, errMsg, ...
        'VariableNames', {'Kp','Ki','Kd','T_settle','overshoot_deg','max_i','errMsg'});
end
