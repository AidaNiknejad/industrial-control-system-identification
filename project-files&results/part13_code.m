%% part13
A=[   0                 1                 0                     0
    (-1*Krock/Irr)    (-1*crock/Irr)    (-1*Omega*Izz/Irr)      0 
      0                 0                 0                     1
      0               (Omega*Izz/Irr)   (-1*Krock/Irr)  (-1*crock/Irr)];

 B=[0        0
   1/Irr    0
   0        0
   0    1/Irr];

C=[ 1   0  0  0
    0   0  1  0];
D=[0 0
   0 0];

s=tf('s');
G=C*inv(s*eye(size(A))-A)*B+D;
G11=G(1,1);
G12=G(1,2);
G21=G(2,1);
G22=G(2,2);