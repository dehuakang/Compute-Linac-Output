function test_interp2
%
%
clear all;
close all;
[x,y]=meshgrid(0:2,0:2);
v=[1:3;4:6;7:9];
figure,mesh(x,y,v);
axis tight;
hold on;
plot3(x,y,v,'.','MarkerSize',15,'Color','g');

[x4,y4]=meshgrid(1:0.1:2,1:0.1:2);
zz=interp2(x,y,v,x4,y4,'bicubic');
mesh(x4,y4,zz);
axis tight;
plot3(x4,y4,zz,'.','MarkerSize',15,'Color','r');