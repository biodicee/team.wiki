SSH
===

We are going to use SSH for two purposes 
  1. connecting from our local computer to our account on the workstation
  2. pulling and pushing our *git* repositories on the workstation


## 1. Connecting to your account on workstation
The first can be acheived very simply after installing ssh on our computer by typing in the terminal

    ssh <user>@kefi118
    
Well, this works only at the university, where the computer's name is visible in the local network. From anywhere else you type

    ssh <user>@162.38.184.118
    
In both cases, you will be asked for the password to your user-account. 

Since you can trust your own computer, there is a convenient way to eliminate that password request. For some applications, a passwordless connection is necessarily required, e.g. for starting parallel jobs on a cluster using *R* or, most importantly, for pulling and pushing *git* repositories to a remote host.

Passwordless connections are a security risk. Therefore, you first need to make sure that the computer that you use locally to connect to our powerful workstation is protected by a [strong password](http://en.wikipedia.org/wiki/Password_strength). 

I will explain here, how you can set a pair of Private and Public keys to enable a passwordless SSH connection. This is done by using `ssh-keygen` in the linux terminal. 

Open a terminal in Linux and do the following line but do not set a password, when asked for! just push *enter*. 

    ssh-keygen -t rsa

When hitting enter, the default key-pair `id_rsa` and `id_rsa.pub` is stored in your users directory `~/.ssh/`. Next, you will be asked for a password to protect the key pair. Don't provide one here !!! SSH is a secure way to communicate without an extra password. The assumption is, that the private key is so safely stored on your own computer, so nobody else except you, the owner, can read it.

That is, why once the key pair is generated, you set the read & write permissions of the private key to "owner-only":

    chmod 0700 ~/.ssh/id_rsa

User permissions are very differently organised in Windows filesystems. If you are using Cygwin or MsysGit you might be able call apply `chmod` but it will usually not affect the file permissions. A solution is to generate the key, copy it to a Linux environment and set the permissions, then copy it back and properly delete it from the Linux computer.

The public key `id_rsa.pub` does not need special protection and now can be copied to the server. 

    cd ~/.ssh
    scp id_rsa.pub <user>@162.38.184.118:~/.ssh/otherkeys/. 

You will be asked for `<user>`s password on the workstation. Each user has an own hidden directory called `.ssh` which contains all the valid public keys in an authorized keys list, which we have to generate in the first place. First, you need to log-in to the workstation, for the last time with your password.

	ssh <user>@162.38.184.118

Then, navigate to the `.ssh`-folder and create an empty file called `authorized_keys` containing your public key

    cd ~/.ssh/
    cat otherkeys/id_rsa.pub >> authorized_keys
    exit

`exit` brings you back to your own computer. Now, check if a login from the client works by opening a terminal at your computer and typing

    ssh <user>@162.38.184.118
    
From now on, you should be granted access to your useraccount without beeing asked for a password.

### Set up an alias for easier access

Having to type something like `<user>@162.38.184.118` each time you want to do a `ssh` or a `scp` can be a bother. However, on Linux there is a way to define an alias for your ssh connections. To do that you have to edit (or create) the file `~/.ssh/config` and put the following inside (the indentation is important):

     Host biodicee
	      User <user>
	      HostName 162.38.184.118

You can now use it in all your ssh-related commands ! Here are some example:

     ssh biodicee 
     scp biodicee:a_file_that_i_want ~/a_place_where_i_want_it
     rsync -azrh my_project biodicee:my_project
     git clone biodicee:some_repo.git

## 2. Pulling and pushing *git* repositories
Of course, when pulling or pushing data from our repository to a remote one, git needs a connection between those two computers. The repositories are stored on the remote workstation under an own username with limited rights. We therefore don't connect to our own user on the workstation, but to a passive user called *git*. This user does not even have a password, so he can't do any harm. 

Still, we need to establish a security check at the door of our remote server. We again use private-public keys (ppk) to make this connection automatic and without need of a password at each login. 

This time, you need root rights to append the key to the *git*'s `authorised_keys` file. For the workstation, only Sonia and Flo have these rights ([see here how to do it](http://162.38.184.118/gitlist/labdocs.git/blob/master/server/setupgitserver.md)). Everyone else has to send his public key manually, e.g. e-mail. After appending the key, you can check if the connection works by

    ssh git@kefi118

When you are using *gitHub*, you will be able to add public keys to your account in the preferences of gitHub. Test the connection with

    ssh git@github.com

