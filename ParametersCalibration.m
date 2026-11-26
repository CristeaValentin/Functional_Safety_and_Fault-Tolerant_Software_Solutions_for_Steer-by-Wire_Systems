clear all;
clc;
% Adaptive Steering Ratio LUT (Signals Generation)
PosRacklLowSpd_mm = [-70;-70;-24;-8;0;8;24;70;70];
PosRacklHighSpd_mm = [-70;-32;-6;-4;0;4;6;32;70];
AgSteerWhl_deg = [-540,-300,-150,-100,0,100,150,300,540];
MinMaxVehSpd_kmph = [0, 300];

% Sanity Checking
VariationTh = 300;
NoiseTh = 5*10^3;
AmplitudeTh = 50*10^3;
TimeCnst = 0.5;%ms

% Decision Mechanisms
RckDiffAmplitudeTh = 5;
StrWhlDiffAmplitudeTh = 300;

% Behavior Checking
SignDiffTimeTh = 50;%ms
RackPosDiffTh = 3;%mm
SteerWhlTqDiffTh = 0.5;%NmSteerWhlTqDiffTh
SteerWhlAgTh = 20;%deg

% Recovery Mechanisms
ErrorCodeRangeTh = 1000;

finished = "DONE!"