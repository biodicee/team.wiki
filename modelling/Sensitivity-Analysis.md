Modelers should:
- Characterize the output distribution, to assess uncertainty.
- Identify the parameters at the origin of the uncertainty.

On reasonably complicated models, we can obtain virtually any comportment with reasonable parameters values. We have to find a way to assess the robustness of a behavior to small perturbation in the input parameters.

## Objective: sample the parameter space.

Map the parameter space on an hyper-cube. Min/max or quantile transformation.

## One Factor At A Time: A bad idea.

OAT seems to be a good idea:
- Baseline point well known, common starting point for all experiments.
- Only the _effect_ of one parameter at a time is measured (even if there is an influence of other parameters, it is still the effect of only one parameter).
- Less bug / model breakdown because we do not venture far from the baseline point. 

But it is not: As the number of dimension goes up, the fraction of the sampled sub-space (included in the unit sphere) goes toward 0. 

## How to build a good variance analysis metric
We want to do:
- Factor ranking
- Factor screening
- Factor mapping

We want the method to have the following properties
1. Take into account scale and shape
2. Multidimensional Averaging
3. Be model independent 
4. Treat grouped factors as factor.

### Methods:
#### Derivative
#### Normalized derivative
#### Monte Carlo Least Square
#### Variance decomposition

## Morris' (pratical) Method to SA

- discretization of the parameter's hypercube into levels
- Random walk into the hypercube (changing each component only once in each walk)
- Measure elementary effect each time \\\( (y(xi +\delta xi) - y(xi)) \\\)
- Do a scatter plot with  \\\( E(|ee|) \\\) as x-axis and V(ee) as y-axis for each parameter.

The x-axis gives the importance of the parameter.
The y-axis gives its "non-linearity"/interference.


