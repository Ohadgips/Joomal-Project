# Joomal-Project
## How To Start Joomla
in the ubuntu terminal
1. `git clone https://github.com/Ohadgips/Joomal-Project.git`   
2. `cd Joomal Project`   
3. `docker compose up -d`  

## Load The Backup Of The Website
after doing the last line   
1. `chmod +x ./backup/restore.sh`   
2. `./backup/restore.sh`   
then can get to the website freely can use need to search - http://localhost:8080   
to go to the admin page - http://localhost:8080/administrator   
(use one of the users to login username and passwords in the user_info.txt file)   

## Important To Backup Before Closing The VMware This How
in the terminal `cd Joomal Project`   
1. `chmod +x ./backup/backup.sh`  
2. `./backup/backup.sh`   
3. `git add .`   
4. `git commit -m "backup number 0??"`
5. `git push`   
