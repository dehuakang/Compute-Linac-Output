function Calculate_E0
% Calculate the E0 value according to the R50
% inpu is the R50,d (cm)
% 4MeV 6MeV 8MeV 10MeV 12MeV & 15MeV
R50_d=[1.68 2.44 3.23 3.98 4.75 5.96];
% test data
%figure,plot(R50_d);
E0=0.818+1.935.*R50_d+0.040.*(R50_d).^2;
% test data of E0
E0
E=[4.16 5.84 7.59 9.37 11.12 13.91];
% Calibration depth
z=[0.83 1.33 1.68 2.29 2.53 3.01];
%figure,plot(z)
Rp=[2.18 3.10 4.06 4.89 5.78 7.27];
%figure,plot(Rp)
Ez=E.*(1-z./Rp)


IterpolationPu_Pcel(Ez)'