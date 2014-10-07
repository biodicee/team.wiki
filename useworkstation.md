# using the workstation


## Versioning project folders


## Lab Docs


## Simulations

The workstation is running with 24 virtual cores that can be used for parallel simulations. There are several ways to do that:
- **by hand**: after logging into the workstation via *ssh*, you can start processes from command line repeatedly
- **running R code autonomously**]: when connected via *ssh*, you can use `screen Rscript` to execute a codefile that is  the parallel capabilities of *snow* and *foreach*. [(Instructions)](http://162.38.184.118/gitlist/labdocs.git/blob/master/R/useRparallel.md)
- **building an R-cluster**: integrating the cores of the workstation as nodes into a temporary cluster. [(Instructions)](http://162.38.184.118/gitlist/labdocs.git/blob/master/R/useRparallel.md)

With the command `htop` you are able to monitor the use of processors and memory on the workstation.
