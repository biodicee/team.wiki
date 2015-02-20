Infrastructure
==============


## Desktop Computers

They are configured after personal preference, using Linux, Windows or Mac. The following things must be considered:

- make sure that the Computer is secured by a [strong password](https://en.wikipedia.org/wiki/Strong_password) for login (using letters, numbers, special characters; avoid dictionary words or names), to prevent internet side attacks.

- For new computers, a fix IP adress needs to be registered with the ISEM IT office (Yannik).
- They also provide a tool to set-up the ISEM printer.

- The computer will be allowed to tunnel without a password to the workstation via ssh private/public key. You have to generate that key and it has to be placed in your user directory on the workstation (by someone with access rights). A login to the workstation via password will not be possible any more. That minimizes the possibilities of hacking into the workstation.

- The computer will be able to connect to the user git on the workstation with the same method. A different key pair is to be used for that.

Again: Be aware that the weak spot to our entire network are the individual desktop computers. It is important to use **strong passwords**. You also should disable the login to your personal computer via ssh and password, if you do not require it.

## Team Laptop
We have a team laptop that is set up with a personal account for every member of the group.

## Workstation

We have a powerfull DELL PC with 24 cores that can be used for simulations and for storing data. It also hosts this website and git repositories that cannot be hosted publicly on GitHub.

The workstation has an own section in the labdocs describing how to use these capacities.

## ISEM cluster

We have access to the ISEM cluster. For more information, check:
http://kimura.univ-montp2.fr/calcul_isem/
