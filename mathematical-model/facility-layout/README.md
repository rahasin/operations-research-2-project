# Facility Layout Optimization – Mathematical Formulation

## 1. Problem Description

The objective of this problem is to determine the optimal locations and orientations of five workstations within an 80 × 80 m production hall while minimizing material handling costs.

The layout must satisfy the following requirements:

- All workstations must remain within the production hall.
- A central aisle, spanning the vertical interval from $Y=35$ to $Y=45$, must remain unobstructed.
- Workstations must not overlap.
- Each workstation can be placed in either its normal or rotated (90°) orientation.
- Material handling distances are measured using rectilinear (Manhattan) distance.

## 2. Input Parameters

### Workstation Dimensions

Each workstation has two possible orientations:

| Workstation | Normal (Width × Height) | Rotated (Width × Height) |
|---|---:|---:|
| 1 | 20 × 25 | 25 × 20 |
| 2 | 20 × 25 | 25 × 20 |
| 3 | 30 × 35 | 35 × 30 |
| 4 | 20 × 30 | 30 × 20 |
| 5 | 20 × 35 | 35 × 20 |

### Material Flow Matrix

The transportation cost coefficients between workstation pairs are defined by the following matrix:

| From / To | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| 1 | 0 | 10 | 15 | 20 | 0 |
| 2 | 10 | 0 | 30 | 35 | 10 |
| 3 | 15 | 30 | 0 | 10 | 20 |
| 4 | 20 | 35 | 10 | 0 | 15 |
| 5 | 0 | 10 | 20 | 15 | 0 |

## 3. Decision Variables

The GAMS model uses the following decision variables:

- $X_i, Y_i$: X- and Y-coordinates of the center of workstation $i$.
- $N_i^{normal}$: Binary variable equal to 1 if workstation $i$ is placed in its normal orientation.
- $N_i^{abnormal}$: Binary variable equal to 1 if workstation $i$ is rotated by 90°.
- $width_i, height_i$: Selected width and height of workstation $i$.
- $Xdiff_{ij}, Ydiff_{ij}$: Absolute differences between the X- and Y-coordinates of workstations $i$ and $j$.
- $a_{ij}, b_{ij}$: Binary variables used in the non-overlapping constraints to relax separation requirements along the X- and Y-axes, respectively.
- $c_{ij}, d_{ij}$: Binary variables used to determine the ordering of workstation coordinates and linearize absolute coordinate differences.
- $z_i$: Binary variable used to determine whether workstation $i$ is placed below or above the central aisle.

## 4. Mathematical Formulation

### 4.1 Objective Function

The objective is to minimize the total material handling cost, calculated as the weighted sum of rectilinear distances between workstation centers:

$$
\min Z =
\sum_{i<j} f_{ij}
\left(Xdiff_{ij}+Ydiff_{ij}\right)
$$

where $f_{ij}$ represents the transportation cost coefficient between workstations $i$ and $j$.

### 4.2 Orientation Selection

Each workstation must have exactly one orientation:

$$
N_i^{normal}+N_i^{abnormal}=1
$$

The selected dimensions are determined by the orientation variables:

$$
width_i =
N_i^{normal}W_i^{normal}
+
N_i^{abnormal}W_i^{abnormal}
$$

$$
height_i =
N_i^{normal}H_i^{normal}
+
N_i^{abnormal}H_i^{abnormal}
$$

### 4.3 Production Hall Boundaries

All workstations must be completely contained within the 80 × 80 m hall:

$$
X_i-\frac{width_i}{2}\geq 0
$$

$$
X_i+\frac{width_i}{2}\leq 80
$$

$$
Y_i-\frac{height_i}{2}\geq 0
$$

$$
Y_i+\frac{height_i}{2}\leq 80
$$

### 4.4 Central Aisle Constraints

The central aisle occupies the region between $Y=35$ and $Y=45$. Each workstation must be located either below or above this aisle.

The binary variable $z_i$ determines the selected side:

$$
Y_i+\frac{height_i}{2}\le
