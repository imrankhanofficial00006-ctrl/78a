# Deploy on Railway

1. Push this folder to a GitHub repo.
2. Railway > New Project > Deploy from GitHub repo (it picks up the Dockerfile).
3. In the same project: New > Database > MySQL.
4. Web service > Settings > Volumes > add a volume, mount path: /data
5. Web service > Settings > Networking > Generate Domain (or add your own).
6. Open https://YOUR-DOMAIN/install/ and enter:
     Host:     mysql.railway.internal
     Database: railway
     User:     root
     Password: the MySQL service's MYSQLPASSWORD variable
   plus your site name and admin login. Click Install now.
7. Log in at /admin/ and delete the install folder from the dashboard.

Keep replicas at 1 (the volume is single-instance).
