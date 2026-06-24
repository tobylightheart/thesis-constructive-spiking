% save rng state
close all;
clear all;
clc;

rng('shuffle');
rng_state = rng;

save('rng_state.mat');