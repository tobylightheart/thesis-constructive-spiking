%% init_spike_times_ideal.m
% relative spike-times: positive spike-pairs (first column);
%                       negative spike-pairs (second column);
%                       spike-triplets (remaining 25 x 25 x 2 matrix)
Dt_pre_mat = zeros(n_pre_dim(1),n_pre_dim(2),2);            
Dt_pre_mat(:,:,1) = [(-50:2:-2)', -inf(25,1), ones(25,1)*(-50:2:-2)];
Dt_pre_mat(:,:,2) = [inf(25,1),   (2:2:50)',  (50:-2:2)'*ones(1,25)];
Dt_pre = zeros(n_pre,2);
Dt_pre(:,1) = reshape(Dt_pre_mat(:,:,1),[n_pre,1]);
Dt_pre(:,2) = reshape(Dt_pre_mat(:,:,2),[n_pre,1]);