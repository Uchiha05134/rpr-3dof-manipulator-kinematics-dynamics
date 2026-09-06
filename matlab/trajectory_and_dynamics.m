clc;clear all;
format short
L2=0.08;L3=0.08;
m2= 69.7; %g
m3= 75.5; %g
g=980; %g/cm^2
%Start point
x=L2;
y=0;
z=.200;

   c30=(sqrt(x^2+y^2)-L2)/L3;
   s30=(sqrt(1-c30^2));
   q30=atan2(s30,c30);
   c10=x/(c30*L3+L2);
   s10=y/(c30*L3+L2);
   d20=z-s30*L3;
   q10=atan2(s10,c10);

  %Pick point
x=L2+.05;
y=0;
z=.250;
   c31=(sqrt(x^2+y^2)-L2)/L3;
   s31=(sqrt(1-c31^2));
   q31=atan2(s31,c31);
   c11=x/(c31*L3+L2);
   s11=y/(c31*L3+L2);
   d21=z-s31*L3;
   q11=atan2(s11,c11);
 %Place point
x=0;
y=L2+0.05;
z=.250;
c32=(sqrt(x^2+y^2)-L2)/L3;
   s32=(sqrt(1-c32^2));
   q32=atan2(s32,c32);
   c12=x/(c32*L3+L2);
   s12=y/(c32*L3+L2);
   d22=z-s32*L3;
   q12=atan2(s12,c12);
 %goal point
x=0;
y=L2;
z=.200;
   c33=(sqrt(x^2+y^2)-L2)/L3;
   s33=(sqrt(1-c33^2));
   q33=atan2(s33,c33);
   c13=x/(c33*L3+L2);
   s13=y/(c33*L3+L2);
   d23=z-s33*L3;
   q13=atan2(s13,c13);

q=q10;d=0;a=0;alpha=0; %for i=1;
T01=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=d20;a=0;alpha=0;  %fori=2;
T12=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=q30;d=0;a=L2;alpha=-pi/2; % for i=3;
T23=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
q=0;d=0;a=L3;alpha=0; %for i=4
T34=[cos(q) -sin(q) 0 a;sin(q)*cos(alpha) cos(q)*cos(alpha) -sin(alpha) -sin(alpha)*d;sin(q)*sin(alpha) cos(q)*sin(alpha) cos(alpha) cos(alpha)*d;0 0 0 1];
T02=T01*T12;
T03=T01*T12*T23;
T04=T01*T12*T23*T34;

figure;
    axis([-.2 .2 -.2 .2 -.5 .5]); % Set axis limits
    xlabel('X-axis'); ylabel('Y-axis'); zlabel('Z-axis');
    view(3); % Set view to 3D
    rotate3d on
Ax1 = [T01(1,4),T02(1,4)];
  Ay1 = [T01(2,4),T02(2,4)];
    Az1 = [T01(3,4),T02(3,4)];
  Ax2 = [T02(1,4),T03(1,4)];
  Ay2 = [T02(2,4),T03(2,4)];
    Az2 = [T02(3,4),T03(3,4)];
  Ax3 = [T03(1,4),T04(1,4)];
  Ay3 = [T03(2,4),T04(2,4)];
   Az3 = [T03(3,4),T04(3,4)];
  Ax4 = [-.01,.01];
  Ay4=  [0,0];
    Az4=  [0,0];
  p1  = line(Ax1,Ay1,Az1,'LineWidth',[3],'Color','k');
  p2  = line(Ax2,Ay2,Az2,'LineWidth',[3],'Color','M');
  p3  = line(Ax3,Ay3,Az3,'LineWidth',[3],'Color','R');
  p4  = line(Ax4,Ay4,Az4,'LineWidth',[12],'Color','B');
  
  drawnow


% for point 1 to point 2
tf1=0;tf2=1;
% for first joint theta 1
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q10 q11 0 0]';
cof=inv(A)*B;
a1o=cof(1,1);a11=cof(2,1);a12=cof(3,1);a13=cof(4,1);
%for second joint d2
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[d20 d21 0 0]';
cof=inv(A)*B;
b1o=cof(1,1);b11=cof(2,1);b12=cof(3,1);b13=cof(4,1);
%for third joint theta 3
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q30 q31 0 0]';
cof=inv(A)*B;
c1o=cof(1,1);c11=cof(2,1);c12=cof(3,1);c13=cof(4,1);


% for point 2 to point 3
tf1=1;tf2=2;
% for first joint theta 1
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q11 q12 0 0]';
cof=inv(A)*B;
a2o=cof(1,1);a21=cof(2,1);a22=cof(3,1);a23=cof(4,1);
%for second joint d2
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[d21 d22 0 0]';
cof=inv(A)*B;
b2o=cof(1,1);b21=cof(2,1);b22=cof(3,1);b23=cof(4,1);
%for third joint theta 3
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q31 q32 0 0]';
cof=inv(A)*B;
c2o=cof(1,1);c21=cof(2,1);c22=cof(3,1);c23=cof(4,1);

% for point 3 to point 4
tf1=2;tf2=3;
% for first joint theta 1
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q12 q13 0 0]';
cof=inv(A)*B;
a3o=cof(1,1);a31=cof(2,1);a32=cof(3,1);a33=cof(4,1);
%for second joint d2
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[d22 d23 0 0]';
cof=inv(A)*B;
b3o=cof(1,1);b31=cof(2,1);b32=cof(3,1);b33=cof(4,1);
%for third joint theta 3
A=[1 tf1 tf1^2 tf1^3;1 tf2 tf2^2 tf2^3;0 1 2*tf1 3*tf1^2;0 1 2*tf2 3*tf2^2];
B=[q32 q33 0 0]';
cof=inv(A)*B;
c3o=cof(1,1);c31=cof(2,1);c32=cof(3,1);c33=cof(4,1);



pause()
n=1;
for t=0:.01:3
    if t<=1
        
q1=a1o+a11*t+a12*t^2+a13*t^3;
d2=b1o+b11*t+b12*t^2+b13*t^3;
q3=c1o+c11*t+c12*t^2+c13*t^3;
dq1=a11+2*a12*t+3*a13*t^2;
dd2=b11+2*b12*t+3*b13*t^2;
dq3=c11+2*c12*t+3*c13*t^2;
ddq1=2*a12+6*a13*t;
ddd2=2*b12+6*b13*t;
ddq3=2*c12+6*c13*t;
    elseif t<=2
q1=a2o+a21*t+a22*t^2+a23*t^3;
d2=b2o+b21*t+b22*t^2+b23*t^3;
q3=c2o+c21*t+c22*t^2+c23*t^3;
dq1=a21+2*a22*t+3*a23*t^2;
dd2=b21+2*b22*t+3*b23*t^2;
dq3=c21+2*c22*t+3*c23*t^2;
ddq1=2*a22+6*a23*t;
ddd2=2*b22+6*b23*t;
ddq3=2*c22+6*c23*t;
    else 
q1=a3o+a31*t+a32*t^2+a33*t^3;
d2=b3o+b31*t+b32*t^2+b33*t^3;
q3=c3o+c31*t+c32*t^2+c33*t^3;
dq1=a31+2*a32*t+3*a33*t^2;
dd2=b31+2*b32*t+3*b33*t^2;
dq3=c31+2*c32*t+3*c33*t^2;
ddq1=2*a32+6*a33*t;
ddd2=2*b32+6*b33*t;
ddq3=2*c32+6*c33*t;
    
    end
  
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


    axis([-.2 .2 -.2 .2 -.5 .5]); % Set axis limits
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
  Ax4 = [-.01,.01];
  Ay4=  [0,0];
    Az4=  [0,0];
set(p1,'X', Ax1, 'Y',Ay1,'Z',Az1)
  set(p2,'X', Ax2, 'Y',Ay2,'Z',Az2)
  set(p3,'X', Ax3, 'Y',Ay3,'Z',Az3)
  set(p4,'X', Ax4, 'Y',Ay4,'Z',Az4)
  
M = [
    ((1/2)*m2*L2^2) + 118144 + m3*L2^2 + m3*L2*L3*sin(q3) + (1/4)*m3*L3^2*(1+sin(q3)^2), 0, (m3/2)*L2*L3*(sin(q1)*cos(q1)*cos(q3) + cos(q1)^2*(cos(q3))) + (m3/4)*L3^2*(sin(q3)*cos(q1)^2*cos(q3));
    0, 0, 0;
    m3*L2*L3*(cos(q1)^2*cos(q3) + sin(q1)*cos(q1)*cos(q3)) + (m3/4)*L3^2*(sin(q1)*sin(q3)*cos(q3)*cos(q1)^2), 0, 58202 + (m3/4)*L3^2*cos(q1)^2
];
%V=[(m3)*L2*L3*(2*sin(q1)*cos(q1)-2*cos(q1)*sin(q1)*sin(q3)-cos(q3)*cos(q1)^2)*dq1+m3*L3^2*(2*sin(q1)*cos(q1)+2*sin(q3)*cos(q2)*cos(q1)^2-2*sin(q3)^2*cos(q1)*sin(q1))*dq1-(m3/2)*L2*L3*dq1^2*((m3/2)*L2*L3*cos(q3))*(cos(q1)^2-sin(q1)^2-2*cos(q1)*sin(q1))*dq1-(m3/4)*L3^2*sin(q3)*(cos(q1)^2-sin(q1)^2-2*cos(q1)*sin(q1)*cos(q3))*dq1+(m3/2)*L2*L3*(cos(q1)^2*cos(q3)-sin(q1)^2*cos(q3)-sin(q3)*cos(q1)*sin(q1)-2*cos(q1)*sin(q1)*cos(q3))*dq3+(m3/4)*L3^2(sin(q3)*cos(q1)^2+sin(q1)*cos(q3)*cos(q1)-sin(q1)^2*sin(q3)+sin(q1)*sin(q3)*cos(q1)-2*sin(q3)*cos(q1)*sin(q1)*cos(q3)+cos(q3)^2*cos(q1)^2-sin(q3)^2*cos(q1)^2)*dq3+(m3/4)*L3^2*sin(q1)dq3^2+(m3/2)L2*L3*cos(q3)dq3*(cos(q1)^2-sin(q1)^2-2*cos(q1)*sin(q1)-(m3*L3^2/4)*sin(q3)*dq3*(cos(q1)^2-sin(q1)^2-2*cos(q1)*sin(q1)*cos(q3)))), -(m3/2)*L3*cos(q3)*dq3; ((m3/2)*L2*L3*(cos(q1)^2*cos(q3)-sin(q1)^2*cos(q3)-sin(q1)*cos(q1)*sin(q3)-2*(cos(q1)*sin(q1)*cos(q3)-cos(q1)^2*sin(q3))*dq1+(m3/4)*L3^2(sin(q3)*cos(q1)^2+sin(q1)*cos(q1)*cos(q3)-sin(q1)^2*sin(q3)+cos(q3)^2*cos(q1)^2-2*sin(q3)*cos(q3)*cos(q1)*sinq(q1)-sin(q3)^2*cos(q1)^2)dq1)-(m3/2)*L2*L3*(cos(q1)^2*cos(q3)*dq1^2)-(m3/8)*L3^2(2*sin(q3)*cos(q3)*cos(q1)^2)dq1^2+(m3/2)*L2*L3*cos(q1)*sin(q3)*(sin(q1)+cos(q1)dq1)-(m3/4)*L3^2*cos(q1)(sin(q1)*cos(q3)-sin(q3)^2*cos(q1)+cos(q3)^2*cos(q1))dq1+m3*l3*c3*dd2-(m3/2)*L3*d2*sin(q3)+(m3/2)*d2*L3*sin(q3)*dq3-(m3/2)*L3^2*cos(q1)*sin(q1)*dq3+(m3/2)*L2*L3*cos(q1)*sin(q3)*dq3*(sin(q1)+cos(q1))-(m3/4)*L3^2*(cos(q1)*dq3(sin(q1)*cos(q3)-sin(q3)^2*cos(q1)+cos(q3)^2*cos(q1)))+(m3/4)*L3^2*sin(q3)*dq3+m3*d2*L3*sin(q3)*dq3-(m3/4)*L3^2*cos(q3)*sin(q3))];
V = [
0;
0;
0
    ];


G=[0;(m2+m3)*g;0];
T=M*[ddq1;ddd2;ddq3]+V+G;
o1(n,1)=Xp;
  o2(n,1)=Yp;
   o3(n,1)=Zp;
  A1(n,1)=t;%Time of traj.
  A2(n,1)=T(1,1);%T at joint 1
  A3(n,1)=T(2,1); %T at joint 2
   A4(n,1)=T(3,1); %T at joint 3

 

  drawnow
  pause(.01)
  n=n+1;
 end
hold on

plot3(o1(:,1),o2(:,1),o3(:,1))

figure
plot(A1(:,1),A2(:,1),'r')
hold on
plot(A1(:,1),A3(:,1),'k')
hold on
plot(A1(:,1),A4(:,1),'g')