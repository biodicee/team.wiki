# Community Weighted Means review
A fresh look at a growing family of indexes. 

[[_TOC_]]

## Review of CWM usage
_First of all, we need to do a review of the way people use CWM. We are on a thin line:_
 * _On the one hand do a review speaking only of CTI is tempting: since it has been proposed by Vincent in 2008, there is only 6 years of literature on the subject and we can hope to cover it rather extensively._
 * _On the other hand most of the results are true for any CWM, but a review of "the properties mean value of a trait in a community" is rather vague and could be boring (in most of cases it would be talking about trivial properties of means). However, I would like to discuss what are the traits that are relevant to use in a CWM framework and why some interpretations are limited to some kind of traits (I'm looking at you Kampichler 2012 !)_ 

_All things considered, I think that we have to find a middle ground. But all along the way we have to keep in mind what comes from the properties. I propose to start with a rather crude review: below is a summary of how the CTI/CXI was used in each article (by chronological order)._

### Devictor 2008

__The CTI is introduced to answer the question:__
Are species distributions tracking climate fast enough. It is an
alternative to a predicted/actual envelope comparison that would
dependent on accurate predictions (with pop. model) and survey.

__Organisms:__ Birds.

__Interpretation:__ 
* Climate warning is favoring high-STI species, thus the CTI increase.
* A temporal CTI shift can be seen as a northward shift of the community (if we consider that the slope CTI/latitude is constant).
 
### Dulvy 2008
Climate change and deepening of the North Sea fish
assemblage: a biotic indicator of warming seas

__Question:__ Are there coherent
assemblage-wide responses to climate change that could be used as a
reprsesentative indicator of changing biological state.

"There is a wide range of desirable indicator properties, including
specificity to a single pressure, sensitivity or strength of response,
the lag in response and the spatial and taxonomic representativeness
of the indicator (Rice & Rochet 2005)."


__Organisms:__ Fish.

__Interpretation:__ (J'ai pas l'impression qu'ils utilisent du CTI)
* Species’ geographic distributions were summarized using the centre
of distribution estimated as the mean latitude weighted by the natural
log of the mean abundance (survey catch) in each statistical rectangle
(Rindorf & Lewy 2006).
* We used four measures of geographic distribution: the mean latitude,
  minimum latitude, maximum latitude and mean depth.
* Latitude anomalies were converted from degrees to kilometres.


### Clavero 2011
__The CTI is studied to answer the question:__ What is the influence of the main current landscape dynamics on climate change community indicators ?

__Organisms:__ Birds.

__Limits outlined:__ 
* STI are by definition scale dependents, so they compute it using the distribution at two spatial scales (Europe/Catalogna).

* "Our results clearly show that climate change indicators based on the composition of bird communities are dependent on land use characteristics. his is due to the variation in mean optimal thermal conditions of bird communities occupying different habitats. [...] We have shown that mean climatic envelope of species can be largely dependent on land uses and disturbance regimes and that this can have important effects in our ability to detect the effects of climate change through community indicators"

 
__Interpretations:__ 
*  Different scale of STI and SAI (altitude) are somewhat correlated but there are outliers. "In spite of these differences at the species level, when information of species occurrences was pooled to
create different community indicators, these were more strongly interrelated than species original data." (Guilhem: Là non plus je suis pas d'accord, en fait si je le suis, mais ce n'est pas un bon argument pour défendre les CWM, si je prends des vecteurs aléatoires, ils seront toujours plus corrélés quand on les pondère par le même vecteur d'abondance. Ce n'est pas une propriété écologiquement interessante)
 
### Godet 2011
Waders in winter long-term changes of migratory bird assemblages facing climate change.pdf

__The CTI is used to :__ Monitor the effect of climate change on
assemblages of species rather than on a species by species basis. 

* _Log-transform:_ As waders are gregarious species and can change from very low to
very high numbers locally (table 1), CTI was calculated from the log
(x + 1)-transformed abundances to account for high variations in
species abundances.
* _Robsutness to abundance data_ We also calculated CTI from the
presence/absence transformed abundances
* _Robustness to removing a sp._ (We therefore tested the robustness
of the temporal trend in CTI to changes in the presence or absence of
particular species. To do so, we randomly and gradually removed
species from the total pool of 23 species, and calculated the trend in
CTI for the remaining species (bootstrap algorithm). This was done for
1000 random removals of 1– 17 species (i.e. 75% of the 23 species). If
the overall trend in CTI was dependent on the dynamics of only few
species, we expected to find a poor robustness of the simulated trends
to the change in the species considered.)

__Interpretations__: the increase in CTI robust to bootstrap
"demonstrates an important reassembly of the wader assemblages at large
spatio-temporal scale on their wintering grounds".
 


### Jiguet 2011
Community responses to extreme climatic conditions

__The CTI is used to:__

* Assess direct and indirect effects of extreme climatic
events such as heat waves and droughts on communities:
    - _Direct_: expected rapid shifts towards the dominance of species
able to cope with the temperature or water availability constraints
imposed by the extreme event.
    - _Indirect_: “climatic debt”, indirect impacts on animal
populations and communities because of habitat modifications,
interaction with other stresses.

* Disentangle the relative importance of neutral and
niche-based processes. 

__Organisms:__ Birds.

__Interpretation:__
* "A temporal increase in CTI (°C per year) directly reflects that the
relative abundance of individuals belong- ing to species dependent on
higher temperatures (i.e.  with a high STI) is increasing within
species assemblages"

* No evidence for a relationship between local increase in CTI and
local temperature anomaly (2003): the consistent and linear increase
in CTI of the French avifauna documented in Devictor et al. (2008) is
probably occurring at its higher rate with no potential acceleration
for extra community adjustment to a particularly high temperature in a
given year.  hot- or cold-dwelling species have not been affected
sufficiently to change metrics obtained at the community level. "The
absence of community changes in a given year may mask important
changes in populations of individual species."

* All successive pairs of index (popualtions size given by poisson
regression) changes are significantly and negatively correlated except
for the comparison between the pairs of years 2003-2004 and 2004-2005:
No re-equilibrium of population sizes after the strong impact of the
heat wave. Specific populations did not seem to be able to recover
rapidly in terms of population density from the negative impact of the
heat wave. The short-term recovery of bird populations of individual
species seems to be the rule except after a strong impact of extreme
high tem- peratures. The non-recovery of breeding populations impacted
by the heat wave inevitably implies changes in local community
composition, which are however not visible when calculating the
instantaneous change in CTI.

__Limits outlined__ : The CTI is not able to detect the non
re-equilibrium of species following the heatwave. (Given buy the fact
that following this year, the tendency in abundance was not correlated
between pairs of years.)


### Devictor 2012 
__The CTI is used to :__ quantify the yearly change in community
composition in response to climate change


__Interpretations:__
* "The [increase] in CTI does not tell which and how particular species are affected by climate change
but integrates the actual decline of cold species, increase of warm
species and the combination of both". We should add: _and a differential
increase or decrease of all species favoring hot species_. 

__Robustness of the result is addressed by__ Re-sampling removing 20% of the species.

__Organisms:__ Birds, Butterflies.

### Kampichler 2012

__The CTI is used to answer the question:__ What
is the impact of climate change on communities. It is an alternative
for diversity indexes (e.g. taxonomic).

__Organisms:__ Birds.

__Interpretation:__ 
* $X_i$ is a trait giving the vulnerability to a pressure (the higher the more sensible).
* Variation of CXI "mirror the average change of each species specific response to that pressure in this assemblage" 
* If the pressure increase, species with a high Xi should increase relatively faster than those with low Xi so the CXI should increase relatively. (faut que je relise)
* They take as example 
  * Pressure = Land use change, Xi = SSI 
  * Pressure = Climate change, Xi = STI (Guilhem: JE SUIS PAS D'ACCORD!, STI n'est pas une mesure de vulnerabilité).

### Barnagaud 2012

__The CTI is used to:__ explore the relationships between the habitat
and thermal dimensions of the ecological niche in European common
birds.

__Organisms:__ Birds.

__Limits outlined:__
1. cold climate species tend to have niche positions in closed
   habitats, as expected by the conjunction of the biogeographic
   history of birds’ habitats, and their current continent-scale
   gradients.
2. There is a positive correlation between thermal and habitat niche
   breadths, a pattern consistent with macroecological predictions
   concerning the processes shaping species’ distributions.
   
### Lindström 2012
Rapid changes in bird community composition at multiple temporal and spatial scales in response to recent cli

__The CTI is used to see:__ how the composition of species assemblages
respond to spatial and short-term change in climate.

Ideally, assessing changes in community composition in response to
climate change should integrate: time delay and scale (different
phenomenon at local -habitat, species interaction- and continental
scale -biogeographical history, gradient-)

__Organisms:__ Birds (Sweden).

__Interpretation:__ 
* The composition of Swedish bird communities seems to rapidly and
closely track changes in summer temperatures.  In all time-series,
there was a significant 1–3 yr lag between summer temperature and CTI.


### Barnagaud 2013

Species’ thermal preferences affect forest bird communities along
landscape and local scale habitat gradient

__The CITI is studied to see if__ it vary systematically along
gradients of forest cover, structure and composition, at both
landscape and local scales.

__Organisms studied:__ Birds.


### Cheung 2013.

Signature of ocean warming in global fisheries catch

They introduce the MTC (Mean temperature of the catch), it is like the
CTI but the STI are a median rather than an average on the species
distribution. 

__They use the MTC to__ characterize the signature of climate-change
effects on global fisheries catch.

__limits outlined:__ fisheries effort affect MTC ? probably not. (STI not correlated to fish size for instance. 

__interpretation:__
Overall, our results suggest that change in the composition of marine 
fisheries catch is significantly related to temperature change in the ocean, 
with an increasing dominance of catches of warmer waters species at 
higher latitudes and a decrease in the proportion of catches of subtropical 
species in the tropics 



### Davey 2013

Impact of climate change on communities revealing species' contribution

J'iamgine que c'est l'article qui propose le concept d'analyse des
contributions par jacknife, même s'ils ne le font pas sur le CTI mais
sur les diversité. (d'ailleurs les STI n'ont pas d'effet sur la
contribution).

Il y a quand même un passage sur le CTI:

_"More recently there has been an effort to use indices that represent
functional aspects of communities to exam- ine the impact of
environmental change. For example, the community temperature index
(CTI) reflects the relative composition of high- versus low-
temperature dwellers in local communities (Devictor et al. 2008). A
Europe-wide cross-taxon analysis of CTI showed consistent northward
shifts of bird and butterfly communities, reflecting the changing
distribution of species with a preference for high temperatures
(Devictor et al. 2012). Although functional indices can provide more
information on the changes in community composition, which and why
individual species contribute to these observed changes is still
poorly understood"_

__Limit outlined:__

- No reliable way to distinguish species contributions. 
- Hard to disentangle effects from climate change from confounding
  variable. Habitat is taken into account in the GAM. 

### Lenoir 2013

Local temperatures inferred from plant communities suggest strong
spatial buffering of climate warming across...

__CiT (Community inferred temperature) are used to:__ see if fine
grained thermal variability as a role in spatial buffering of climate
changes outside of mountainous area.

The CiT is computed by linking temperature (locally measured
-bottum-up- or globally measured -top down-) to Ellenberg averaged
values (as described in
[Diekmann 2003](http://www.sciencedirect.com/science/article/pii/S1439179104701437#).

The usage of EaV is more than debated
[Zelený 2011](http://onlinelibrary.wiley.com/doi/10.1111/j.1654-1103.2011.01366.x/full),

### Roth 2014

Plants, birds and butterflies short-term responses of species
communities to climate warming

__The CTI is used to :__ To measure whether communities changed
towards warm- dwelling species. (As opposed to traditional measure
such as species richeness because it takes into account
species-specific sensitivity to temperature). And whether this changes
remain stable across the altitudinal gradient.

Ils utilisent aussi un CTV (Community temperature variation) qui est
la standard deviation des STI. Ils s'en servent pour préciser les
patterns: "_If in a community, there were warm-dwelling species
invading, the CTV would increase, and if there were cold-dwelling
species disappearing, the CTV would decrease; in both cases, the CTI
would increase._"

Ils mappent leurs variations de CTI/CTV à une distance en altitude (à
la manière de Devictor 2008, sauf qu'ils considèrent la pente
CTI/altitude comme constante par groupe taxonomique)

Par contre après ils veulent tester si leurs variations de CTI
normalisées en mètres dépendent de l'altitude (par des LMM). Ce qui du coup est
assez précaire puisque la normalisation implique que le gradient
CTI/altitude est constant à mon humble avis...). C'est pas capital
puisque ce n'est qu'une normalisation donc ça ne changera pas la
corrélation, mais c'est pas hyper logique.

__Interpretation:__
- "_Our results are based on the assumption that community temperature
index (CTI) and community temperature variation (CTV) are accurate
descriptions of the average and variation of temperature niches of
species in the local communities. If this assumption is correct, then
CTI and CTV values of different species groups in local communities
that experienced the same climatic conditions should be positively
correlated._" (c'est le cas)
- bird communities changed towards warm-dwelling species at similar
rates at all altitudes, but the rate tends to decrease with altitude
for plants and butterflies. (Hypothèse pour l'expliquer: en altitude
le micro-climat est plus découplé des gradients généraux et si les
oiseaux sont plus mobiles et seront plus influencé par la temperature
que par les conditions microclimatiques. Les plantes (et les papillons
qui en dépendent) bougent moins.

__Limits outlined__:

- land use could be at the origin of CTI varaition. The only way to
  disentagle this is to do manipulative experiments testing /à priori/
  hypothesis.

__Organisms:__ Plants, Birds, Butterflies (Switzerland)


### Zografou 2014

__The CTI is used to see:__ If species are driven out of protected
areas by global warming.

__Organisms:__ Butterflies (Greece)


- _"At transect level, the average Species Temperature Index of all
  species was weighted by species’ total abundance, in order to estimate
  a Community Temperature Index for each year. Then the respective
  transect community temperature indices for the years 1998 and 2011
  were compared using a Wilcoxon rank sum test, to conclude whether
  there has been a significant change in butterfly community thermal
  structure"_ (result: yes,  W = 344, n = 42, P = 0.0036)

- _"Increase of community temperature indices was found in all
  habitats except for the agricultural areas where the community
  temperature index had decreased_". About the habitat: "_We attribute
  this pattern to both the presence of natural hedges and tree lines
  providing shade at field edges, as well as to irrigation systems,
  which have recently been found to buffer butterfly communities
  against the effects of drought in the Mediterranean: Despite their
  anthropogenic origin, our evidence suggests that cool or moist
  microhabitats provided by mosaic agricultural landscapes may play a
  role in supporting butterfly populations under the increased thermal
  stress of the summer over a period of climate warming._"

- _"To ensure that the CTI change did not result from phenological
  change, we repeated the process of index calculation for all visits
  during the summer except for the first in 1998 and the last
  in 2011. CTI again showed a significant increase between time periods,
  implying that changes in butterfly community composition were
  independent of any advancement in mean flight dates by the constituent
  species."_

- J'ai aucune idée de la façon dont ils mettent leurs barres d'erreur
  sur les CTI.


### Princé 2014

__The CTI is used to:__ test the hypothesis that a changing winter
climate should favor the formation of winter bird communities
dominated by warm-adapted species.

__Organisms:__ Wintering birds (USA)

__Limits outlined:__

- _"The analysis of changes in CTI alone; however, does not identify
which species are most influential in driving changes at the community
level or shed light on which population dynamics are driving these
changes (e.g., extinction vs. colonization)."_
- Climate change might not be the only reson for species shift. 

__Interpretations:__

- The CTI _"measures the balance between low- and high-temperature
  dwelling species in a com- munity. CTI is derived from individual
  species’ cli- matic preferences (Species Temperature Index, STI) as
  measured by the long-term average temperature expe- rienced by a
  species over its range. If species are shifting polewards in
  response to a warming climate, then changes in wintering bird CTI
  could result from either extirpation-driven retractions along the
  ‘warm’ range boundary and/or colonization-driven expansions along
  the ‘cold’ range boundary."_
- _"our second hypothesis was that smaller- bodied species would
  contribute more strongly to CTI changes because higher
  surface-area-to-volume ratios make them relatively more sensitive to
  climatic vari- ability in extreme environments"_
- Contribution is computed by a jacknife method, remove a species, the
  contribution of a speices is given by the percentage difference
  between the slope with and without the focal species. (The slope are
  computed from the data using a GLMM). Those contributions are then
  linked to traits (body size). 


### Bertrand 2011
Fait un CTI pour les plantes pour s'en servir comme variable de climat

__The CTI-like is used to:__ Infer climatic conditions at a given
location and time. The differences between plants-reconstructed
temperatures and climatically reconstructed temperatures could be that
the reshufflling of plants lags behind the climate changes.

__Organisms:__ Plants (France). 

They create a model of a transfert function, giving the temperature as
a function of the floristic assemblage. The CTI could be seen as such
a transfert function, with the training dataset being the European
atlas, because it effectively link an assemblage of species to a
temperature. But it is much more sophisticated than that:

They use Weighted averaging partial least squares (WAPLS)
regression. WAPLS was first described in ter Braak and Juggins (1993)
and has since become popular in palaeolimnology for reconstructing
(predicting) environmental values from sub-fossil biological
assemblages, given a training dataset of modern species and
envionmental data.

According to them, WAPLS "is an improvement of the Weighted Averaging
method that used the residual correlations in the species data sets,
and is based on a multi-component analysis termed Partial Least
Squares regression41. We used the WA-PLS method as a linearity filter
of the plant species-temperature relationship."

Then they used a second algorithm:

"We subsequently used the residuals resM1 of this WA-PLS model to
calibrate a new floristic model based on floAss: resM1 = g(floAss)
(model 2). We fitted this correlation with BRF (Breiman’s Random
Forest) regression techniques that incorporate interactions between
plant species and the non-linear relationship between species and
temperature." 

The main difference in my opinion between the CTI "transfert function"
and a real transfert function is that the CTI is not learned on the
assembly scale: in transfert function the learning task is to link a
particular assembly (the vector of abundances) to a temperature. In
the CTI we only link each species to a temperature, and the estimation
is the weighted average of thoses predictions.

The goal is not the same:

- The CTI is made to quantify the effect of temperature changes on
  assembly composition. It makes sense to focus on the variation of
  distribution of the thermal trait STI. The CTI is no more than a
  summary statistics for the trait distribution. Using it as a
  transfert function is rash to say the least.
- A transfert function is made to have the best prediction of
  temperature given an assembly. It makes sense to use the information
  of the whole assembly as calibration (as a consequence if the
  temperature can be measured, the difference between this estimate
  and the true measure can indeed be used as a measure of the
  inadequacy between assembly and temperature)

### Violle 2012

Explique les limites des approches qui négligent la
variabilité infraspécifique.

"The mean field theory has been widely adopted in trait- based
community ecology where the focus is on trait differences between
co-occurring species. Indeed, McGill et al. stated that ‘to be useful
to community ecology, traits should vary more between than within
species’."

This article focus on the need of taking into account intrasepific
variability when studying community assembly. The main argument is
that this method underestimate niche overlapp and leads to erroneous
conclusion when using the ecological filters framework (both internal and external).

They identify 6 component of trait variance:
- IP, variation of trait values among individuals within population;
- PC, variation of population mean trait values within community;
- CR , variation of community mean trait values within regional pool;
- IC, variation of trait values among individuals within community;
- PR, variation of population mean trait values within regional pool;
- IR, variation of trait values among individuals within regional pool.

They derive 3 "T-statistics"

- IP/IC : within-population variance conditional within the community,
  mesure of niche packing and quantifies the strength of internal
  filtering.
- IC/IR : community-wide variance relative to the total variance of
  the regional pool, assessed at the individual level. Quantifies the
  strengh of the external filtering.
- PC/PR : Idem but assesed at the population mean level. Allows to
  identify which filtering process act on sp average or on individual
  values.

Relier IP/IC à la diversité taxonomique permet de distinguer les
scénarios niche/neutre/individual variation. En effet quand les niches
sont plus larges pour un même pool régional la diversité:
- diminue dans le cadre de la théorie de la niche,
- ne change pas dans le cadre de la théorie neutre,
- augmente dans le cadre de la théorie des variations individuelles.




## Properties and limits of CWM

_This section should presents the algebraic/analytical results we found on the CTI: the idea is to answer the question: how does a CWM works ? Knowing that, what can we say and cannot say when we use it ?_ 
## New interpretation of CWM variations
_This section should presents the extensions of CTI that we propose: now that we know how it works and what are the pitfalls, can we squeeze more information out of it ?_ 
## Case Studies
_This section would illustrate our new ideas by applying it to concrete cases in the STOC dataset_ 
