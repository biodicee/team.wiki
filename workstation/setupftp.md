# Fileserver

Every user on the workstation has an own working directory where files can be stored. There is no personal storage limit except the harddrive space. It should not used for a general backup.
Appropriate uses would be the storage and backup of large simulation datasets or finished projects for archiving. For running projects a remote git repository should be used instead.

## Access your files remotely

To access the files of your simulation or to copy your personal backups to the harddrive you can connect to the workstation via ssh and access the files.

### Linux

From *Ubuntu*, you can easily transfer files from and to the workstation by setting up a network folder (using ssh). Just open a file browser window and click on ** File | Connect to Server**. A window will come up:

> **Server Details**
>
> Server: `162.38.184.118`	Port: 22
>
> Type: `SSH`
>
> Folder: `/`
>
> **User Details**
>
> User name:  *********
>
> Password:   *********


Clicking on *Connect* should show you a file browser window with the content of your home directory on the workstation.


### Windows & Mac

From *Windows* you always will need to use a client with an own user interface installed on your computer, because the Windows explorer does not support ssh connections. [Filezilla](https://filezilla-project.org/) is very good for that.
It also allows to link to the private key on your hard-drive to make the login passwordless (a requirement for the workstation, since password logins were turned off).

(No experience with Macs so far)

<!--


## About FTP server

Wikipedia says:
> File Transfer Protocol (FTP) is a standard network protocol used to transfer files from one host to another host over a TCP-based network, such as the Internet.

This means, it allows the copying and browsing of files on a remote computer. The *ftp* transfer is by default done in plain text, i.e. it is easy to compromise. Therefore this transfer protocol is nowadays protected by encryption. Since *ssh* is already running on our system for safe user authentication we can use this easily for file transfer. That combination of *ssh* and *ftp* is known as *sftp*.


**DOES NOT WORK!**


## ssh
Quite conveniently, ssh is already containing an own internal ftp daemon wich transfers
As first step, I backuped and edited the file `/etc/ssh/sshd_config` (file specifications [here](http://www.openbsd.org/cgi-bin/man.cgi?query=sshd_config))

I added the following lines

	#Subsystem sftp /usr/lib/openssh/sftp-server
	Subsystem sftp internal-sftp

	Match Group sftpusers
		ChrootDirectory %h
		AllowTCPForwarding no
		ForceCommand internal-sftp

Then, i restarted ssh server

	sudo service ssh restart

As a final step, git and each user with sftp access needs to be added to the group `sftpusers`.

	groupadd sftpusers
	usermod -a -G sftpusers git
	usermod -a -G sftpusers <username>

Very good explanations can be found on  [Wikibooks](https://en.wikibooks.org/wiki/OpenSSH/Cookbook/SFTP).

## vsftpd
In Ubunut, the easiest way seems to be using the FTP daemon (i.e. a service running silently in the  background) [vsftpd](https://help.ubuntu.com/10.04/serverguide/ftp-server.html).

Installation is simple:

	sudo apt-get install vsftpd
-->
