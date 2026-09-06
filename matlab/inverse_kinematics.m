clc;clear all;
format short

L1=1;L2=.8;L3=.8;


   x=0.8;
   y=0.5;
   z=0.6;
   
   c3=(sqrt(x^2+y^2)-L2)/L3;
   s3=(sqrt(1-c3^2));
   q3=atan2(s3,c3);
   c1=x/(c3*L3+L2);
   s1=y/(c3*L3+L2);
   d2=z-s3*L3;
   q1=atan2(s1,c1);
Xp=(cos(q1)*(cos(q3)*L3+L2));
Yp=(sin(q1)*(cos(q3)*L3+L2));
Zp=d2+sin(q3)*L3;

q=q1;d=0;a=0;alpha=0; %for i=1;
T01=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=d2;a=0;alpha=0;  %fori=2;
T12=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=q3;d=0;a=L2;alpha=-pi/2; % for i=3;
T23=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=0;a=L3;alpha=0; %for i=4
T34=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
T02=T01*T12;
T03=T01*T12*T23;
T04=T01*T12*T23*T34;

figure;
    axis([-2 2 -2 2 -2 2]); % Set axis limits
    xlabel('X-axis'); ylabel('Y-axis'); zlabel('Z-axis');
    view(3); % Set view to 3D
Ax1 = [T01(1,4),T02(1,4)];
  Ay1 = [T01(2,4),T02(2,4)];
    Az1 = [T01(3,4),T02(3,4)];
  Ax2 = [T02(1,4),T03(1,4)];
  Ay2 = [T02(2,4),T03(2,4)];
    Az2 = [T02(3,4),T03(3,4)];
  Ax3 = [T03(1,4),T04(1,4)];
  Ay3 = [T03(2,4),T04(2,4)];
   Az3 = [T03(3,4),T04(3,4)];
  Ax4 = [-.1,.1];
  Ay4=  [0,0];
    Az4=  [0,0];
  p1  = line(Ax1,Ay1,Az1,'LineWidth',[3],'Color','k');
  p2  = line(Ax2,Ay2,Az2,'LineWidth',[3],'Color','M');
  p3  = line(Ax3,Ay3,Az3,'LineWidth',[3],'Color','R');
  p4  = line(Ax4,Ay4,Az4,'LineWidth',[12],'Color','B');
  
  drawnow

pause()
n=1;
r=.3;
  for t=0:.01:5

x=0.5+r*cos(t);
y=0.5+r*sin(t);
z=2*r*cos(t/2);

   c3=(sqrt(x^2+y^2)-L2)/L3;
   s3=(sqrt(1-c3^2));
   q3=atan2(s3,c3);
   c1=x/(c3*L3+L2);
   s1=y/(c3*L3+L2);
   d2=z-s3*L3;
   q1=atan2(s1,c1);
Xp=(cos(q1)*(cos(q3)*L3+L2));
Yp=(sin(q1)*(cos(q3)*L3+L2));
Zp=d2-sin(q3)*L3;

q=q1;d=0;a=0;alpha=0; %for i=1;
T01=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=d2;a=0;alpha=0;  %fori=2;
T12=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=q3;d=0;a=L2;alpha=-pi/2; % for i=3;
T23=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=0;a=L3;alpha=0; %for i=4
T34=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
T02=T01*T12;
T03=T01*T12*T23;
T04=T01*T12*T23*T34;

  
  Ax1 = [T01(1,4),T02(1,4)];
  Ay1 = [T01(2,4),T02(2,4)];
    Az1 = [T01(3,4),T02(3,4)];
  Ax2 = [T02(1,4),T03(1,4)];
  Ay2 = [T02(2,4),T03(2,4)];
    Az2 = [T02(3,4),T03(3,4)];
  Ax3 = [T03(1,4),T04(1,4)];
  Ay3 = [T03(2,4),T04(2,4)];
   Az3 = [T03(3,4),T04(3,4)];
  Ax4 = [-.1,.1];
  Ay4=  [0,0];
    Az4=  [0,0];

  set(p1,'X', Ax1, 'Y',Ay1,'Z',Az1)
  set(p2,'X', Ax2, 'Y',Ay2,'Z',Az2)
  set(p3,'X', Ax3, 'Y',Ay3,'Z',Az3)
  set(p4,'X', Ax4, 'Y',Ay4,'Z',Az4)
  
  o1(n,1)=Xp;
  o2(n,1)=Yp;
   o3(n,1)=Zp;
  drawnow
  pause(.01)
  n=n+1;
  end
hold on
plot3(o1(:,1),o2(:,1),o3(:,1))