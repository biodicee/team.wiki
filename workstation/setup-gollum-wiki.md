To get gollum running on Linux, follow the [installation guide on GitHub](https://github.com/gollum/gollum/wiki/Installation). 


to start it as a background `screen` on the workstation
    
    sudo su gollum
    cd ~/labdocs
    screen -dmS wiki gollum
    exit

for checking all screens open in the background: `screen -ls`

for reconnecting to the wiki: `screen -r wiki`

leaving the wiki running and returning to the shell: `Ctrl` + `A` and `D`

closing the background screen: `Ctrl` + `C`
