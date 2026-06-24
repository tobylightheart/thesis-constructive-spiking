%% STDC_eligibility.m
% logical index of eligible spike cases
e_s_0 = ~(Dt_pre(:,1) >= -T_p) & ~(Dt_pre(:,2) <= T_n);   % none
e_s_p = (Dt_pre(:,1) >= -T_p)  & ~(Dt_pre(:,2) <= T_n);   % positive
e_s_n = ~(Dt_pre(:,1) >= -T_p) & (Dt_pre(:,2) <= T_n);    % negative
e_s_t = (Dt_pre(:,1) >= -T_p)  & (Dt_pre(:,2) <= T_n);    % triplet