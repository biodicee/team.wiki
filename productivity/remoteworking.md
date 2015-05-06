# Working remotely

A common organisational challenge in research is the work from other places than the usual office, like at home, from a conference or while meeting with collaborators.

It is one simple solution to use a mobile computer for the work in the office and elsewere, maybe enhanced by a docking station and a big screen and proper keyboard in the office. But this has some shortcommings:

 - Data safety: If you rely on only one computer you might tend to neglect regularly backing up the data. Additionally, mobile computers are at higher risk of drive failures or loss due to physical damage or theft.
 - Performance trade-off: Notebooks are available for all kinds of purposes, ranging from simple office tasks to heavy gaming. For computational science, you will need a computer for writing, communication, statistics and plotting (all easy stuff, but demanding a decent keyboard and screen) but also capable of running simulations. Still it should not be to heavy or large for your mobile work.

The alternative would be to have separate devices for mobile work. In the office you'd work on a proper desktop computer without being concerned about weight. For mobile use you would have a lightweight solution that allows you to perform the minimal tasks. Several issues that need to be solved in that case:

 - keep all important files in sync using cloud storage and version control repositories. As a side effect, this ensures efficient back-ups.
 - keep e-mails, bookmarks, notes and bibliographic software synced
 - access the computational power of the desktop computer remotely to perform heavy computational tasks

This section provides a summary of software tools that help acheiving this.

## File syncing

### via Cloud services

Cloud storage, particularly Dropbox, are free up to a certain data amount and charge a fee beyond that. Further, it is easy to share project directories with collaborators.

For university research groups, even a company plan might be interesting providing all members of the group ample cloud space.

They provide a software (a desktop client) that automatically synchronises a directory on your computer with the files stored on their server. Alternatively, you can access the data from any computer by logging in to your account via the dropbox website.

In most cases, even a history of your data is kept, which means you can restore a previous version of the file. These clients are so efficient and convenient that you hardly have to worry about the file syncing any more.

A critique is that the data are not truely "private" any more. Although the companies store the files encrypted they can access the entire content of your account under certain conditions, for instance on request of national authorities.

Dropbox seems to be very well aware that the customers trust in their privacy policy is very important. Still they store the data on servers in the US which makes them vulnerable to NSA and co. Other providers advertise with data servers in the EU or Switzerland.

### Sharing files

Sharing folders in Dropbox is convenient because nowadays everyone has a dropbox account. All participants have a copy of the files on their PC or can access it through the dropbox website. For large projects this feature might be limited by the fact that not everybody has sufficient storage space for joining a directory or that people do not trust their files to cloud providers.

However, I think it is no good practice to push people into using a commercial service like Dropbox. In Dropbox, but also most other providers, you can share files with people who do not have an account by sending them a direct link via e-mail.

#### Open source providers

There is one distinct category of cloud storage providers that do not use own proprietary software and clients but host private cloud servers that were developed by an open source community, most likely OwnCloud.

Their webserver runs an instance of OwnCloud for you that is customizable and fully encryptable. It also provides additional features like the hosting of calendars, contacts or browser bookmarks. This flexibility and privacy might come at the cost of lower reliability.


#### List of providers
Provider    |  free limit   |     pay plan (monthly)                |   notes
------------|---------------|------------------------------|------------------
[Dropbox](https://www.dropbox.com/)     |         2 GB  |   100 GB for 9,99 $  |  excellent client, most people have it, expensive if you need more than 2GB but don't need 100GB
[Onedrive (Microsoft)](https://onedrive.live.com)    |   15GB   | 100 GB for 1,99 €  | excellent integration with Windows, nice to share Photos, criticized for privacy standards
[Amazon OwnDrive](https://www.amazon.de/clouddrive/home/) | 5 GB | 20GB for 2,99€  | very bad privacy, scalable to higher storage
[Wuala](https://www.wuala.com/) | 0GB | 5GB for 0.99€ , 20GB for 2,99€ | freely scalable, very high privacy (private key), powerful but complicated client
OwnCube   |  0 GB      |  25 GB for 1,50 €  | scalable up to 1000GB, open source software, customizable, highest privacy, unstable


### File storage server

Most universities provide file servers for working groups and researchers.

#### UM2 file server
...

#### own fileserver

A very flexible but work intensive solution is keeping an own file server that is accessable by each user of the working group. Basically, this can be any computer that is permanently connected to the Internet with a fixed IP adress. Linux systems are most secure and easy to configure for this job.

In case of our Workstation, each user has an account on the workstation that is used for the assignment of rights and that keeps an own working directory. This working directory can be accessed via FTP using a ssh authentication (see below). This is quite straightforward for Linux computers where you can set up a permanent link to the directory that looks just like a normal directory.

The Microsoft Windows Explorer does not support FTP and thus a separate file browser is required. A convenient one is FileZilla because it can read, copy, delete, rename and to some extend even open files from the server ( [Read more about how to set up FTP](/workstation/setupftp.md) ).

It is not as convenient as the cloud storage solutions, because after editing the files you still need to copy them to the server. Also, with this method a versioning of the files is not available.

#### self hosted OwnCloud
...

## VPN connections

ISEM provides a virtual private network (VPN) that members of the institute can connect to. This tunnels the connection of your mobile or home computer through the university network, which means you are surfing the internet using an official university based IP address. This is useful if you want to access journal content that is made available after a library subscription of the UM2 or CNRS, which means it is available if your IP address is associated to those institutions. 

Setting up a VPN on your computer is usually easy and only requires your e-mail credentials (university mail address and password). 

### Windows 8
Hit the windows button and type `VPN` and chose the menu item to configure VPN connections. 

...

### Ubuntu 

## Remote connections

In some cases you will need to connect directly to your remote computer. For example if you forgot to copy important files to the cloud storage or if you want to run simulations.

There are different issues with that:

- **You need to locate the remote computer on the Internet.** That is not trivial, since most private computers do not have a fixed adress on the internet. But University computers do.
- **You have to pass the firewall of the University.** Usually, the computers within the university network are hidden behind a firewall, so hackers cannot even try to break into them. The IP adress of the computer you want to reach needs to allow connections from the internet. These could be limited to a certain IP adress or a range of IP adresses. But this is problematic for mobile work, because your IP adress will change frequently.
- **You need a secure authentication method via ssh.** To make sure that nobody can get unauthorized access to the computer (for instance by brute force guessing of a password), this should not depend on a weak password. Public-private key authentication is an easy way to achieve that.
- **communication should be encrypted.** This is to ensure that while you are connected to the remote computer nobody can eavesdrop while the data find their way through several routers of internet service providers to your current computer.

### ssh connection with private-public key pair

Via ssh you can remotely access the filesystem of Linux computers with a fix IP adress.

### Desktop emulation in Linux
...


### Remote Desktop connections to Windows

Windows comes with a client and server for remote desktop connections. This can be set up quite easy for computers that 'see' each other in a local network. Routing through the internet is difficult and requires a so called Remote Desktop *connection host*  that provides the routing and the authentication between the two computers.

Some Universities provide such servers to permit remote desktop connections through the firewall. The UM2 does not have such a service.

Via OneDrive, Microsofts cloud storage, you can enable remote access to all data stored on the computers harddrive. Before you confirming that access through a confirmation link received via e-mail. Then you can access the files through the web-app, given that the target computer is switched on.


### Using third-party remote desktop service providers

There are a couple of services like Teamviewer (entirely platform independend) or Adobe Connect (Windows and Mac) that work around all the issues by building an own, secured tunnel between the two computers. However, these services are expensive or, as for Teamviewer, only free for private use. Universitary or non-profit use is not included in that permisison.

Some Universities have volume licenses for Adobe Connect. The UM2 does not.
