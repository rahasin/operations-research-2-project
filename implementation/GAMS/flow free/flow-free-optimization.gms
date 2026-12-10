sets
i xloc /1*7/,
k color /1*6/
;

alias (i,j);

binary variables
x(i, j, k);

free variable z;

parameters
ip(i, j, k) initial points /1.2.1 1, 2.2.2 1, 3.4.5 1, 3.5.4 1, 4.1.1 1, 4.3.6 1,
                            4.4.3 1, 6.1.2 1, 6.4.4 1, 7.1.3 1, 7.3.5 1, 7.7.6 1/,
M big M constant /10000/
;

equations
obj,
initials,
singleCell,
pathNotInitialGT,
pathNotInitialLT,
pathInitialGT,
pathInitialLT
;

obj .. z =e= sum(k, sum(i, sum(j, x(i, j, k))));
initials(i, j, k)$(ip(i, j, k)) .. x(i, j, k) =e= ip(i, j, k);
singleCell(i, j) .. sum(k, x(i, j, k)) =l= 1;

pathNotInitialGT(i, j, k)$(not ip(i, j, k)) ..
    x(i, j, k)
    + (x(i+1, j, k)$(ord(i)+1 <= card(i)))
    + (x(i, j+1, k)$(ord(j)+1 <= card(j)))
    + (x(i-1, j, k)$(ord(i)-1 > 0))
    + (x(i, j-1, k)$(ord(j)-1 > 0))
    =g= 3 - (M * (1 - x(i, j, k)));

pathNotInitialLT(i, j, k)$(not ip(i, j, k)) ..
    x(i, j, k)
    + (x(i+1, j, k)$(ord(i)+1 <= card(i)))
    + (x(i, j+1, k)$(ord(j)+1 <= card(j)))
    + (x(i-1, j, k)$(ord(i)-1 > 0))
    + (x(i, j-1, k)$(ord(j)-1 > 0))
    =l= 3 + (M * (1 - x(i, j, k)));

pathInitialGT(i, j, k)$(ip(i, j, k)) ..
    x(i, j, k)
    + (x(i+1, j, k)$(ord(i)+1 <= card(i)))
    + (x(i, j+1, k)$(ord(j)+1 <= card(j)))
    + (x(i-1, j, k)$(ord(i)-1 > 0))
    + (x(i, j-1, k)$(ord(j)-1 > 0))
    =g= 2 - (M * (1 - x(i, j, k)));

pathInitialLT(i, j, k)$(ip(i, j, k)) ..
    x(i, j, k)
    + (x(i+1, j, k)$(ord(i)+1 <= card(i)))
    + (x(i, j+1, k)$(ord(j)+1 <= card(j)))
    + (x(i-1, j, k)$(ord(i)-1 > 0))
    + (x(i, j-1, k)$(ord(j)-1 > 0))
    =l= 2 + (M * (1 - x(i, j, k)));


model freeFlow /all/;
option optca = 0;
option optcr = 0;

solve freeFlow using mip min z;

display x.l;
