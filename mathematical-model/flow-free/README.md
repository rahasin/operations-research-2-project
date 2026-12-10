# Flow Free Puzzle – Mathematical Formulation

## 1. Problem Description

The Flow Free problem is modeled on a 7 × 7 grid containing six different colors. Each color has a predefined starting point and ending point that must be connected through a continuous path.

The paths must satisfy the following rules:

- Each path connects the two endpoints of the same color.
- Movement is allowed only between horizontally or vertically adjacent cells.
- Diagonal movements are not allowed.
- Each cell can be assigned to at most one color.
- Each endpoint must have exactly one connected neighboring cell.
- Each other colored cell must have exactly two connected neighboring cells.

## 2. Input Parameters

### Grid and Colors

- Grid size: 7 × 7.
- Number of colors: 6.
- Rows and columns are indexed from 1 to 7.
- Colors are indexed from 1 to 6.

### Initial and Terminal Points

The predefined endpoints are specified as follows:

| Color | Starting Point | Ending Point |
|---|---|---|
| 1 | (1, 2) | (4, 1) |
| 2 | (2, 2) | (6, 1) |
| 3 | (4, 4) | (7, 1) |
| 4 | (3, 5) | (6, 4) |
| 5 | (3, 4) | (7, 3) |
| 6 | (4, 3) | (7, 7) |

## 3. Decision Variables

The final formulation uses the following decision variables:

- $x_{ijk}$: A binary variable equal to 1 if cell $(i,j)$ is assigned to color $k$, and 0 otherwise.
- $z$: A continuous variable representing the objective function value.

The binary variable $x_{ijk}$ determines which cells are occupied by each color.

## 4. Mathematical Formulation

### 4.1 Objective Function

The objective is to minimize the total number of colored cells across the grid.

The objective function is:

$$
\min z = \sum_{i=1}^{7}\sum_{j=1}^{7}\sum_{k=1}^{6}x_{ijk}
$$

This objective encourages the model to find paths using the minimum possible number of cells while satisfying the constraints.

### 4.2 Initial and Terminal Point Constraints

All predefined endpoints must be assigned to their corresponding colors.

For every predefined point $(i,j,k)$:

$$
x_{ijk}=1
$$

These constraints ensure that the starting and ending points of each color remain fixed.

### 4.3 Single-Color Assignment Constraint

Each cell can be assigned to at most one color:

$$
\sum_{k=1}^{6}x_{ijk}\leq 1
\qquad \forall i,j
$$

This constraint prevents different colored paths from occupying the same cell.

### 4.4 Path Constraints

The path constraints ensure that each colored cell has the required number of neighboring cells of the same color.

Let $N(i,j)$ denote the set of valid horizontal and vertical neighbors of cell $(i,j)$ within the 7 × 7 grid.

For predefined endpoint cells, the cell itself and its same-color neighbors must satisfy:

$$
x_{ijk}+
\sum_{(p,q)\in N(i,j)}x_{pqk}
=2
$$

For other cells, the corresponding condition is:

$$
x_{ijk}+
\sum_{(p,q)\in N(i,j)}x_{pqk}
=3
$$

These conditions are activated when $x_{ijk}=1$ and relaxed otherwise using Big-M constraints.

More specifically:

**For predefined endpoint cells:**

$$
2-M(1-x_{ijk})
\leq
x_{ijk}+
\sum_{(p,q)\in N(i,j)}x_{pqk}
\leq
2+M(1-x_{ijk})
$$

**For other cells:**

$$
3-M(1-x_{ijk})
\leq
x_{ijk}+
\sum_{(p,q)\in N(i,j)}x_{pqk}
\leq
3+M(1-x_{ijk})
$$

where $M$ is a sufficiently large positive constant.

Since each endpoint is fixed to its corresponding color, it must have exactly one same-color neighbor. Similarly, every other colored cell must have exactly two same-color neighbors.

### 4.5 Variable Domains

The cell-color assignment variables are binary:

$$
x_{ijk}\in\{0,1\}
$$

The objective variable is unrestricted in sign in the GAMS implementation.

## 5. Initial Modeling Approach

An initial formulation was developed using two types of binary variables:

- A connection variable indicating whether two cells are connected.
- A color-assignment variable indicating whether a cell belongs to a particular color.

The initial model included constraints for endpoint connections, internal-cell connections, single-color assignment, valid movements, and consistency between connected cells and their colors.

A dummy objective function equal to zero was used because the initial formulation focused on finding a feasible solution.

However, this implementation could not be solved using the available CPLEX Community Edition. Therefore, the formulation was revised to use cell-color assignment variables and an objective function minimizing the total number of colored cells.

## 6. Implementation

The revised formulation was implemented in both Python (Pyomo) and GAMS.

The GAMS implementation includes:

- A binary variable for cell-color assignment.
- Fixed endpoint constraints.
- Single-color assignment constraints.
- Separate path constraints for predefined endpoints and other cells.
- Big-M constraints to activate path conditions only for selected cells.
- An objective function minimizing the number of colored cells.

After solving the model, the resulting cell-color assignments are used to reconstruct and visualize the 7 × 7 grid.

## 7. Individual Contribution

The mathematical modeling and implementation of the Flow Free problem were part of the group project. My primary responsibility was the Flow Free modeling and GAMS implementation, including the revised formulation, its constraints, and the solution process.
