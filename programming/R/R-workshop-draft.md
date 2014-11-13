Ideas for an R workshop: 

The idea is to share stuff we learned by working with R and 
that has saved us a lot of time. Here is a quick list of 
packages, topics and/or functions.

- ggplot2
  - syntax, idea of it 
  - linking data to aesthetics (aka aes()) 
- plyr/dplyr: the split/apply/combine strategy
  - plyr
  - data.table + dplyr
    - why is data.table faster ? 
    - pipe
- parallelism : 
  - general considerations (environments)
  - explicit parallelism
    - foreach
    - foreach + plyr
- good practices in R 
  - software management
    - update R ! (e.g. ward distance in hclust)
    - update.packages (e.g. vegan and parallelism)
  - coding conventions
    - who cares ?
    - google conventions (https://google-styleguide.googlecode.com/svn/trunk/Rguide.xml)
    - hadley's style (http://r-pkgs.had.co.nz/style.html)
- misc
  - paste0 instead of paste(..., sep='')
  - R is slow
    - proper usage of types: avoid data.frames
  - metaprogramming ?
- rmarkdown
