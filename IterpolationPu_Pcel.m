function Pu=IterpolationPu_Pcel(Ez)
x=[4 6 8 10 12 15 20]';
y=[0.955 0.963 0.971 0.978 0.984 0.989 0.994]';
%pu=interp1(x,y,Ez,'linear');
[p1,gof]=fit(x,y,'poly4','Robust','on','Normalize','on');
%figure('name','fitting of Pu'),plot(p1,x,y);
pu=p1(Ez);

Pu=pu;


