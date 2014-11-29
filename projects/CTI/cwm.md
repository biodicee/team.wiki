<!-- --- title:  Community Weighted Meanings -->
A fresh look at a growing family of indexes. 

[(See also the review)](/projects/CTI/review)

[[_TOC_]]

# Introduction: sum up the information of the trait value distribution.

The CTI (and by extension other indices like this one like the Mean
Catch Temperature [Cheng2013], the community weigted lattitude
[Dulvy 2008] altitude [Clavero 2011] or Ellenberg averaged values
[Lenoir 2013]) are functional indices used to answer the question "is
there a reshuffling of a community in response to a perturbation
?". These kind of phenomenon are not always well captured by diversity
indices.


Build a CWM is come up with an indices able to sum up the properties
of the trait value distribution in the community.  (For the trait
choice see sect. 2, for a more informative summary of the trait
distribution value, see sect 3.). Indeed, for a community with
\\\(N\\\) individuals, \\\(R\\\) species, chariacterized by a relative
abundance \\\(p_i\\\) (and absolute abundance \\\( N_i \\\)) and a
trait value \\\(t_i\\\) the CMW is the mean value of the trait in the
community:

$$CWM = \sum_{i=1}^R p_i t_i = \frac{1}{N} \sum_{i=1}^R N_i t_i$$

We indeed consider that each individual of a given species \\\(i\\\)
as a trait value of \\\(t_i\\\), i.e. that there is no intraspecific
variability.

# Robustness, specific contribution and partition of a CWM.

The observation of a variation in a community weighted means leads to a
series of legitimate questions:

- Are these variations robust to an imperfect sampling of the
  community ?
- Are these variations driven by a handful of species ? What is the
  contribution of each species ?


In the following we propose to clearly distinguish the two questions
mentioned earlier by addressing them with different methods. 

In the current literature using CTI 
[Godet 2011, Devictor 2012, Davey 2013, Princé 2014] these questions
are addressed using a jackknife like approach: the indices is computed
on a subset of the data, and the conclusions are compared to the ones
derived from the whole dataset.

In most of the cases, 1-jackknife are performed one species is removed
at a time (with the notable exception of [Devictor 2012]) and the
conclusions about the robustness are qualitative. Moreover,
[Davey 2013] proposed a way to quantify the the contribution of each
species, by using the difference in the slope of the indices
(normalized by the initial value of the indices).


## Assess robustness of a CWM with a bootstrap.
## Assess specific contribution with a jacknife-like approach.
## CMW without abundances ?

# Link a CWM variation to a environmental parameter variation is deeply rooted into the niche theory

# How to take into account information about the variance of the trait.

# Conclusion: CWM to look out for scenarios. 
