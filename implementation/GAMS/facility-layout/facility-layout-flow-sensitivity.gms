$Title Station Placement Optimization with Sensitivity Analysis

Sets
    stations         /1*5/
    station_pairs    "Pairs of stations";

Alias (stations, i, j);

Parameters
    costs(i, j)        "Transportation cost between stations"
    normal_heights(i)  "Normal heights of stations"
    normal_widths(i)   "Normal widths of stations"
    abnormal_heights(i) "Abnormal heights of stations"
    abnormal_widths(i)  "Abnormal widths of stations";

Table costs(i, j) "Transportation cost"
        1      2      3      4      5
    1   0      10     15     20     0
    2   10     0      30     35     10
    3   15     30     0      10     20
    4   20     35     10     0      15
    5   0      10     20     15     0;

Parameters
    normal_heights(i)  /1 25, 2 25, 3 35, 4 30, 5 35/
    normal_widths(i)   /1 20, 2 20, 3 30, 4 20, 5 20/
    abnormal_heights(i) /1 20, 2 20, 3 30, 4 20, 5 20/
    abnormal_widths(i)  /1 25, 2 25, 3 35, 4 30, 5 35/;

Scalars
    M     "Big-M value" /100/
    epsilon /0.1/;

Variables
    X(i)       "X-coordinates of stations"
    Y(i)       "Y-coordinates of stations"
    N_normal(i) "Binary: station in normal state"
    N_abnormal(i) "Binary: station in abnormal state"
    width(i)   "Width of stations"
    height(i)  "Height of stations"
    X_diff(i, j) "Absolute difference in X"
    Y_diff(i, j) "Absolute difference in Y"
    a(i, j)     "Binary for X separation"
    b(i, j)     "Binary for Y separation"
    c(i, j)     "Binary for X order"
    d(i, j)     "Binary for Y order"
    z(i)       "Binary for corridor separation"
    obj        "Objective value";

Binary Variables
    N_normal(i), N_abnormal(i), a(i, j), b(i, j), c(i, j), d(i, j), z(i);

Equations
    obj_def
    state_constraint(i)
    width_def(i)
    height_def(i)
    in_hall_x_lower(i)
    in_hall_x_upper(i)
    in_hall_y_lower(i)
    in_hall_y_upper(i)
    corridor_below(i)
    corridor_above(i)
    abs_x_diff_1(i, j)
    abs_x_diff_2(i, j)
    abs_x_diff_3(i, j)
    abs_x_diff_4(i, j)
    abs_y_diff_1(i, j)
    abs_y_diff_2(i, j)
    abs_y_diff_3(i, j)
    abs_y_diff_4(i, j)
    binary_sum(i, j)
    a_rule_1(i, j)
    a_rule_2(i, j)
    b_rule_1(i, j)
    b_rule_2(i, j)
    c_rule_1(i, j)
    c_rule_2(i, j)
    d_rule_1(i, j)
    d_rule_2(i, j)
    non_overlap_x(i, j)
    non_overlap_Y(i, j)
;

* Objective function
obj_def .. obj =e= sum((i, j)$(ord(i) < ord(j)), costs(i, j) * (X_diff(i, j) + Y_diff(i, j)));

* State constraint
state_constraint(i) .. N_normal(i) + N_abnormal(i) =e= 1;

* Width and height definitions
width_def(i) .. width(i) =e= N_normal(i) * normal_widths(i) + N_abnormal(i) * abnormal_widths(i);
height_def(i) .. height(i) =e= N_normal(i) * normal_heights(i) + N_abnormal(i) * abnormal_heights(i);

* Hall constraints
in_hall_x_lower(i) .. X(i) - width(i)/2 =g= 0;
in_hall_x_upper(i) .. X(i) + width(i)/2 =l= 80;
in_hall_y_lower(i) .. Y(i) - height(i)/2 =g= 0;
in_hall_y_upper(i) .. Y(i) + height(i)/2 =l= 80;

* Corridor constraints
corridor_below(i) .. Y(i) + height(i)/2 =l= 35 + M * z(i);
corridor_above(i) .. Y(i) - height(i)/2 =g= 45 - M * (1 - z(i));

* Absolute difference constraints for X
abs_x_diff_1(i, j)$(ord(i) < ord(j)) .. X_diff(i, j) =l= X(i)-X(j) + M *(1- c(i, j));
abs_x_diff_2(i, j)$(ord(i) < ord(j)) .. X_diff(i, j) =l= X(j)-X(i) + M *(c(i, j));
abs_x_diff_3(i, j)$(ord(i) < ord(j)) .. X_diff(i, j) =g= X(i)-X(j) - M *(1- c(i, j));
abs_x_diff_4(i, j)$(ord(i) < ord(j)) .. X_diff(i, j) =g= X(j)-X(i) - M * c(i, j);

* Absolute difference constraints for Y
abs_y_diff_1(i, j)$(ord(i) < ord(j)) .. Y_diff(i, j) =l= Y(i)-Y(j) + M *(1- d(i, j));
abs_y_diff_2(i, j)$(ord(i) < ord(j)) .. Y_diff(i, j) =l= Y(j)-Y(i) + M *(d(i, j));
abs_y_diff_3(i, j)$(ord(i) < ord(j)) .. Y_diff(i, j) =g= Y(i)-Y(j) -M *(1- d(i, j));
abs_y_diff_4(i, j)$(ord(i) < ord(j)) .. Y_diff(i, j) =g= Y(j)-Y(i) - M *( d(i, j));

* Binary summation constraint
binary_sum(i, j)$(ord(i) < ord(j)) .. a(i, j) + b(i, j) =l= 1;

* Linearization rules for a
a_rule_1(i,j)$(ord(i) < ord(j)) .. X_diff(i,j) =l= M * (1 - a(i,j));
a_rule_2(i,j)$(ord(i) < ord(j)) .. X_diff(i,j) =g= epsilon - M * a(i,j);

* Linearization rules for b
b_rule_1(i,j)$(ord(i) < ord(j)) .. Y_diff(i,j) =l= M * (1 - b(i,j));
b_rule_2(i,j)$(ord(i) < ord(j)) .. Y_diff(i,j) =g= epsilon - M * b(i,j);

* Linearization rules for c
c_rule_1(i, j)$(ord(i) < ord(j)) .. X(i) - X(j) =g= -M * (1 - c(i, j));
c_rule_2(i, j)$(ord(i) < ord(j)) .. X(i) - X(j) + epsilon =l= M * c(i, j);

* Linearization rules for d
d_rule_1(i, j)$(ord(i) < ord(j)) .. Y(i) - Y(j) =g= -M * (1 - d(i, j));
d_rule_2(i, j)$(ord(i) < ord(j)) .. Y(i) - Y(j) + epsilon =l= M * d(i, j);

* Non-overlapping constraints for X and Y
non_overlap_x(i, j)$(ord(i) < ord(j)) .. X_diff(i, j) =g= ((width(i) + width(j)) / 2) - M *a(i, j) ;
non_overlap_y(i, j)$(ord(i) < ord(j)) .. Y_diff(i, j) =g= ((height(i) + height(j)) / 2) - M * b(i, j);

Model placement_model /all/;

* Sensitivity Analysis Loop
Parameter sensitivity_results "Results of sensitivity analysis";
Scalar increment /5/, max_iterations /4/;
Scalar new_cost;


* Initialize results table
Set iterations /1*4/;
Table results(iterations,*) "Results for each iteration"
        "cost(1,5)"   "obj"
    1       0           0
    2       0           0
    3       0           0
    4       0           0;

Loop(iterations$(ord(iterations) <= (max_iterations)),
    new_cost = costs('1', '5') + increment;
    costs('1', '5') = new_cost;
    Solve placement_model using mip minimizing obj;
    results(iterations, 'cost(1,5)') = new_cost;
    results(iterations, 'obj') = obj.l;
);


Display results;
