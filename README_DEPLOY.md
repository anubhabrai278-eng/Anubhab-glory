# ANUBHAB TEAM - auto run

Missing from this bundle (copy from your repo): thunderFF_pb2.py, assets/ (logo.png, qr.png), accounts/users data.

## Option A: VPS (Ubuntu), runs forever + starts on reboot
    sudo bash setup_vps.sh
    systemctl status anubhab      # check
    journalctl -u anubhab -f      # logs

## Option B: Railway / Render / Heroku
Upload this folder to GitHub, connect the repo. Procfile + requirements.txt are used automatically.
Add a persistent disk/volume for users.json, coupons.json etc. or data resets on redeploy.

## Option C: Docker
    docker build -t anubhab .
    docker run -d --restart=always -p 80:20000 -v anubhab-data:/app anubhab

## Option D: Termux / any Linux (auto-restart loop)
    pkg install tmux -y; tmux
    bash start.sh
