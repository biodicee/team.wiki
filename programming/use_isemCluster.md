# ISEM cluster

ISEM cluster have many cores and can be useful but it's little tricky to use. Especially you are not comfortable with the use of a linux terminal. 
Everything I will present here is from [kimura web site](http://kimura.univ-montp2.fr/calcul_isem/)

## Account creation

You have to ask for an account on the kimura web site [here](http://kimura.univ-montp2.fr/aide/index.php?a=add)
They will send you your login and password in 24 or 48 hours, it's quite fast.

## Cluster connexion

Congratulations! You have an account.
Now you can access to the cluster via a terminal with linux or via putty with windows.

On linux, it's very simple, you just have to type the command below and type your password.

    ssh login@162.38.181.181

## File transfert

You can use filezilla if you're not comfortable with linux commands but the most fast way is to use scp

    scp ~/path/original_file login@162.38.181.181:/home/login/path/

Ex: 

    scp /home/alain/git/test_cluster.r adanet@162.38.181.181:/home/adanet/

In the opposite way if I want to import some results from the cluster:

    scp -r -p adanet@162.38.181.181:/home/adanet/result_folder /home/alain/simulations_results/

The `-r` option permits to import all the folder and not just one file. The `-p` print the file transfert in the terminal. 

This command is quite long and ask for password, but you can connect without password, we will do that.

## Connection without password (on linux)

The first thing to do is to create the private and public key on your computer:

    ssh-keygen -t rsa

The last command created your keys in the ~/.ssh folder. "id_rsa" is the private key and "id_rsa.pub" be the public one. Now, you have to copy your public key on the server:
    
    scp ~/.ssh/id_rsa.pub login@162.38.181.181:~/

The server will ask for your password. We have almost done, now connect to the server and add the public key to the file of authorized keys:

    ssh login@162.38.181.181
    cat  id_rsa.pub >> /home/login/.ssh/authorized_keys
    exit

You can try to connect to the cluster. Normally, it doesn't ask for password.

## Cluster utilisation

The cluste use a job "master", Sun Grid Engine, which manage the cores. So, you have to submit your intructions in a *.sge file. The command are in BASH.
Exemple, "test.sge": 

    #!/bin/bash
    # job name:
    #$ -N test
    #
    # which directory to use, here the current working directory:
    #$ -cwd
    #

    Rscript test.R

To launch the job:

    qsub test.sge

### Consulter l'état de la queue des jobs

    qstat

### Consulter uniquement ses jobs
    qstat | grep $USER

### Consulter uniquement les jobs qui tournent
    qstat -s r

### Delete a job

    qdel your_job_ID

### Run a job in parallel

You have to specify in your .sge file, you want to use more than one node.
Exemple:

Exemple, "test_parallel.sge": 

    #!/bin/bash
    # job name:
    #$ -N test
    #
    # which directory to use, here the current working directory:
    #$ -cwd
    #
    # you will use "robin" parallel environment in specifying -pe option, with 20 cores: 
    #$ -pe robin 20
    
    # The argument PE_HOSTFILE will contain names of nodes and number of cores SGE give you 
    Rscript test_foreach.R $PE_HOSTFILE
    
So in your script R, you want to have the list of nodes and cores SGE gave you. So, a example:

    library(doSNOW)
    library(foreach)
    
    # Reading the file contains cores and nodes names
    args <- commandArgs(TRUE)
    peFile = args[1] #In Rscript command, the first argument is $PE_HOSTFILE
    
    Node_list = read.table(peFile, sep= "" ,header=F, stringsAsFactors=F)

    # nodes 
    node_Names = Node_list[,1]
    nb_slots = Node_list[,2]
    workers=rep(node_Names, nb_slots)

    nbworkers <- length(workers)

    #We will Run in parallel mode (socket) with
    cl <- makeSOCKcluster(workers)
    registerDoSNOW(cl)
    
    # Do your job!
    foreach(...) %dopar% ...
    
    stopCluster(cl)
    
    
#### Knowing the name of all the parallel environment (other than robin)

Environment list
    qconf -spl 

Knowing the allocation rules of a parallel environment:
    qconf -sp parallel_environment_name

The different allocation rules:
* 1. « pe_slots »: all the slots will be on the same nodes
* 2. « round robin »: The slots are distributed one by node
* 3. « fill up »: Slots are distributed on a first node until it is full