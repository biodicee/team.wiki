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


## Assess robustness to sampling.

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


## Assess specific contributions.

As we have seen the usual way to assess specific contribution to a
variation of CWM is to consider the difference in slopes in this
indice when. In
[another document](http://www.eleves.ens.fr/home/doulcier/projects/shift/report/report.html)
we shown that this method was equivalent to computing:

$$C^*_k = \Delta p_k (t_k - \overline{t_{i \neq k}})$$ 

In the following we derive a new expression for the specific
contribution, that cannot be interpreted using the jacknife image but
that have nicer properties.

$$\Delta CWM = \sum_{i=1}^R \t_i \Delta p_i \text{(by linearity of a CWM with respect to relative proportions)} $$
$$\Delta CWM = \left ( \sum_{i \neq j} \t_i \Delta p_i \right ) - t_i \Delta p_j  $$

As the sum of relative abundances is always one, we have:

$$\sum_i^R \Delta p_i = 0 \leftrightarrow \delta p_j = - \sum_{i \neq j} \delta p_i

Thus:
$$\Delta CWM = \left ( \sum_{i \neq j} \t_i \Delta p_i \right ) - t_i \sum_{i \neq j}  \delta p_i   $$
$$\Delta CWM = \sum_{i \neq j} \Delta p_i \t_i(t_i-t_j)   $$

As \\\(\Delta p_j (t_j - t_j) = 0 \\\):

$$\Delta CWM = \sum_i^R \Delta p_i \t_i(t_i-t_j)   $$

As a consequence, we have:

$$R \Delta CWM = \sum_{j=1}{R} \sum_{i=1}{R} \Delta p_i (t_i - t_j)$$

Because the sum is commutative: (thanks Sonia, it is much easier to explain this way!):
$$R \Delta CWM = \sum_{i=1}{R} \sum_{j=1}{R}  \Delta p_i (t_i - t_j)$$
$$R \Delta CWM = \sum_{i=1}{R}  \Delta p_i \sum_{j=1}{R}  (t_i - t_j)$$
$$\Delta CWM = \sum_{i=1}{R}  \Delta p_i \frac{1}{R}\sum_{j=1}{R}  (t_i - t_j)}$$
$$\Delta CWM = \sum_{i=1}{R}  \Delta p_i \Omega_i = \sum_{i=1}{R} C_k $$

With \\\(\Omega_i\\\) the thermal originality of the species, computed
as the mean trait difference between this species and the species of
its community.

The adventages of this new expression are:
- The sum of all contribution is the CWM variation, they can easily be
  converted into percent and their sum is 100%, wich was not the case
  when we where speaking of percent of the initial CWM [Davey 2013].
- It opens the way to a lot of interesting decomposition of the CWM
  varitaitons as the contribution of two species is the sum of their
  contribution. Interesting partitions of the CWM variations would be
  between the species with positive/negative variation of relative
  abundances, and species with a positive or negative thermal
  originality.



# Link a CWM variation to a environmental parameter variation is deeply rooted into the niche theory

# How to take into account information about the variance of the trait.

# Conclusion: CWM to distinguish scenarios. 
