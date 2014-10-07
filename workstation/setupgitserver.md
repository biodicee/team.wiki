Share a self-hosted repository on a remote computer
===================================================

This assumes, the *git* repo is stored on a Linux Computer. All developers will be able to access this repository via SSH to clone the repo, pull and push their changes.

I mainly followed the procedure given by [Kenn Wilson](http://www.kennwilson.com/notes/2013/08/self-hosted-remote-git-repositories/)

First install git

	$ sudo apt-get install git

Then we set up a new user called 'git' to manage the repository. This user won't have any rights on the computer except the ones required for this purpose. The contributors to the git repository will be using SSH to authenticate to this user, so he allows them to work.

	$ sudo useradd -m -d /var/git -s /bin/bash -c 'Git' git

What else does this command do? It creates a user (`useradd 'Git' git`) and creates (parameter `-m`) and locates (`-d /var/git`) it's home directory and sets *bash* to be the command-line interpreter for this user.


## allow developers to access user 'git' on workstation via *ssh*
Next step is to give your user 'git' a list of people who are allowed to enter. This is done via SSH-keys. [The users have to generate a set of private and public keys on their own computers first](http://162.38.184.118/gitlist/labdocs.git/blob/master/useSSH.md) and send it to a user with admin rights on the workstation (Sonia or Flo).

The admin can append the key to 'git's `authorized_keys` file. This is a bit tricky, because your own user does not see the files owned by 'git'. It's for reasons of security that they are only visible for user 'git'. User 'git' however, does not have a log-in account, disabling him to make any changes himself. So, first, copy the file into 'git's folder `.ssh`.

	$ cd /path/to/key/on/your/computer/
    $ scp id_rsa.pub <your_username>@162.38.184.118:~/.ssh/otherkeys/id_rsa_<name>.pub

Alternatively, if the public key already is placed on the workstation in the user's .ssh/otherkeys folder you can copy it from there after logging in to the  workstation.

	$ ssh <your_username>@162.38.184.118
	$ scp id_rsa.pub /home/<username>/.ssh/otherkeys/id_rsa.pub /var/git/.ssh/otherkeys/id_rsa_<name>.pub


Then, log-in to your account (if you aren't already) and switch to user git.

	$ ssh <your_username>@162.38.184.118
	<your_username>@kefi118:~$   sudo su git
	[sudo] password for <your_username>:
	git@kefi118:/home/<your_username>$ cd ~/.ssh

Now you can see the files in `.ssh` and change them with superuser rights. You are in the `.ssh` directory now where the `authorized_keys` file is stored. You can append the public key with

	git@kefi118:~/.ssh$   cat otherkeys/id_rsa_<name>.pub >> authorized_keys
	git@kefi118:~/.ssh$   exit

'exit' brings you back to your user on workstation. That's it. Now, the local users - the developers - will be able to access the server as user git by typing

    $ ssh git@162.38.184.118

without beeing asked for a password. If this does not work, *git* will not be able to pull or push stuff from there. Particularly for Windows clients, some extra work might be necessary to get *git* running smoothly through *ssh*.


## create new repositories

First, login to the workstation as superuser (kefi or schneider). Then become user git and go to the repository directory.

	ssh <user>@162.38.184.118
	sudo su git
	cd ~/repos/

create a new folder and initialise a git here. Then exit to your computer

	mkdir newrepo.git
	cd newrepo.git
	git init --bare
	exit
	exit

From your local computer, there might be the following situations:
	- you did not start versioning for this project yet.
	- you already have an existing project directory that is versioned by git.

can either clone the new repository and fill it with content, or, if the repository already exists under

	git remote
	git remote add workstation git@162.38.184.118:~/repos/newrepo.git
