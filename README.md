# Joomal-Project:

## General Information:
- About us

Yuval Shwartz and Ohad Gips, software engineering students from afeka college.

- What task we have been given?

Create a website with all the course glossary using joomla for the website and MySQL for the database operating with docker.
'
- What we created?

created a user friendly website containing a smart search and categorize using joomla with bash script to setup, to cleanup, to reload , to backup the web and to automate it all with git.

- What did we use:
1. Joomla
2. MySQL
3. Bush(Scripting)
4. Docker
5. Linux(Ubuntu)
6. Git/GitHub

## How To Start Joomla:
in the ubuntu terminal
1. `git clone https://github.com/Ohadgips/Joomal-Project.git`   
2. `chmod +x Joomal-Project/backup/setup.sh`   
3. `./Joomal-Project/backup/setup.sh`  
note: setup is a bash script that do the folowing:
- Runs the Joomla project and all its components in the background.
- Reload the last save file to the website.
   
then you can get to the website freely just search - http://bush script that localhost:8080   
or to go to the admin page search - http://localhost:8080/administrator   
(you can use one of the users in the user_info.txt file to login to the admin web  )

## Delete All Changes Done By The Current File
in the terminal 
1. `chmod +x Joomal-Project/backup/cleanup.sh`
2. `./Joomal-Project/backup/cleanup.sh`

## Important To Backup Before Closing The VMware This Is How
in the terminal
1. `cd Joomal Project`   
2. `chmod +x ./backup/backup.sh`  
3. `./backup/backup.sh`   
4. `git add .`   
4.1 add who you are: `git config --global user.email "you@example.com"`
    and `git config --global user.name "Your Name"`
5. `git commit -m "backup number 0??"`
6. `git push` 
