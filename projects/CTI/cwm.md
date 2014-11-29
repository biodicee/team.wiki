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

Bootstraping is a off the shelf way to estimate statistical parameters
of a complicated or unknown underlying distribution. It allows to
straighforwardly derive estimates of confidence interval and control
and check the stability of the results. It is a modern extension of
the jacknifes approaches.

Bootstraping means computing the indices from multiple re-sampling (as
many as possible) of the data: as opposed to jackknife methods the
number of observation in each re-sampling is equal to the initial
dataset as the draw is made with replacement.

On of the adventages of bootstrap based-method is that we can easily
derive confidence interval for the CWM: a 95% confidence interval can
the range in which lies the middle 95% bootstraped values of the
CWM. This value has the adventage of being easy to explain and to
interpret. 

Furthermore, as the specific question here is to see if the estimate
of the CWM is robust to the sampling of the community, we propose to
do it at the individual level rather than the specific level,
i.e. rather than doing a multitude of \\\(R\\\) random species draw,
we would do multiple draw of \\\(N\\\) individuals from the
dataset. This way we would address not only the robustness of the
indices to the presence or absence of some species but also to error
in their relative abundances.


## Assess specific contribution with a jacknife-like approach.


## CMW without abundances ?

# Link a CWM variation to a environmental parameter variation is deeply rooted into the niche theory

# How to take into account information about the variance of the trait.

# Conclusion: CWM to distinguish scenarios. 
