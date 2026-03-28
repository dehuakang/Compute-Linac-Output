function out=Calibration(varargin)
%
% 注意的地方： 本程序使用的电离室材料为PMMA，厚度为
% msgbox('PTW 30006/30013,Wall material is PMMA,Build-up cap material is PMMA,Kmm*Katt=0.9725','Km & Katt');
% Nx->N_d,air
CS=1.136;
CO=1.133;

Tpr=[0.50 0.53 0.56 0.59 0.62 0.65 0.68 0.70 0.72 0.74 0.76 0.78 0.80 0.82 0.84]';
Sw_a=[1.135 1.134 1.133 1.130 1.127 1.123 1.119 1.116 1.111 1.105 1.099 1.090 1.080 1.069 1.059]';
Swall_a=[1.105 1.104 1.102 1.099 1.096 1.091 1.087 1.084 1.079 1.073 1.066 1.057 1.047 1.037 1.027]';
Mu_Ro=[1.031 1.031 1.030 1.030 1.031 1.031 1.032 1.033 1.035 1.038 1.041 1.045 1.051 1.056 1.062]';
Alpha_tpr=[0.500 0.640 0.665 0.690 0.706 0.722 0.743 0.796 0.810 0.825 0.840]';
Alpha_04=[0.449 0.280 0.240 0.210 0.195 0.180 0.160 0.120 0.110 0.105 0.100]';
Alpha_10=[0.698 0.535 0.430 0.360 0.320 0.295 0.260 0.190 0.170 0.160 0.150]';
Alpha_20=[0.886 0.690 0.595 0.530 0.475 0.440 0.390 0.300 0.260 0.240 0.230]';
Alpha_40=[0.992 0.870 0.752 0.680 0.630 0.600 0.540 0.430 0.390 0.360 0.340]';
Alpha_55=[1.000 0.945 0.845 0.780 0.730 0.690 0.630 0.520 0.470 0.440 0.420]';


if nargin<1 || nargin>2
    error('Usage: Calibration(0.5735,''PDD'') or Calibration(0.6547,''TPR'')');
    return;
end
if isequal(varargin{1},'CS')
    out=CS;
    return;
end
if isequal(varargin{1},'CO')
    out=CO;
    return;
end
tpr_val=0;
if nargin==2
    if isequal(varargin{2},'PDD')
        pdd_val=varargin{1};
        tpr_val=1.2661*pdd_val-0.0595;
    else 
        isequal(varargin{2},'TPR')
        tpr_val=varargin{1};
    end
end
        

[p1,gof]=fit(Tpr,Sw_a,'poly4','Robust','on','Normalize','on');
figure('name','fitting of S_w,air'),plot(p1,Tpr,Sw_a);
S_wa=p1(tpr_val);  
str_swa=num2str(S_wa);

[p2,gof]=fit(Tpr,Swall_a,'poly4','robust','on','normalize','on');
figure('name','fitting of S_wall,air'),plot(p2,Tpr,Swall_a);    
S_walla=p2(tpr_val)

[p3,gof]=fit(Tpr,Mu_Ro,'poly5','robust','on','normalize','on');
figure('name','fitting of ''\frac{\mu}{\rho}'''),plot(p3,Tpr,Mu_Ro);
Mu_rho=p3(tpr_val)

%
[p_04,gof]=fit(Alpha_tpr,Alpha_04,'poly4','robust','on','normalize','on');
figure,plot(p_04,Alpha_tpr,Alpha_04);
T_04=p_04(tpr_val);
[p_10,gof]=fit(Alpha_tpr,Alpha_10,'poly4','robust','on','normalize','on');
figure,plot(p_10,Alpha_tpr,Alpha_10);
T_10=p_10(tpr_val);
[p_20,gof]=fit(Alpha_tpr,Alpha_20,'poly4','robust','on','normalize','on');
figure,plot(p_20,Alpha_tpr,Alpha_20);
T_20=p_20(tpr_val);
[p_40,gof]=fit(Alpha_tpr,Alpha_40,'poly4','robust','on','normalize','on');
figure,plot(p_40,Alpha_tpr,Alpha_40);
T_40=p_40(tpr_val);
[p_55,gof]=fit(Alpha_tpr,Alpha_55,'poly4','robust','on','normalize','on');
figure,plot(p_55,Alpha_tpr,Alpha_55);
T_55=p_55(tpr_val);
thick=[0.04 0.10 0.20 0.40 0.55]';
T_tpr=[T_04 T_10 T_20 T_40 T_55]';
% define the thickness
t=0.0565;
[p_t,gof]=fit(thick,T_tpr,'poly3','robust','on','normalize','on');
figure('name','fitting of \alpha'),plot(p_t,thick,T_tpr);
alpha=p_t(t)
pu=(alpha*S_walla*Mu_rho+(1-alpha)*S_wa)/S_wa;
str_pu=num2str(pu);
str=['S_water,air= ',str_swa,' ,    P_u= ',str_pu,'    '];
msgbox(str,'S_w,a   &  P_u  Value is: ');
