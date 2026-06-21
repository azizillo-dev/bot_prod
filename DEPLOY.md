# Git deploy

Server path:

```bash
/home/nabiyev/taxibot_prod
```

First setup on server:

```bash
git clone https://github.com/azizillo-dev/bot_prod.git /home/nabiyev/taxibot_prod
cd /home/nabiyev/taxibot_prod
cp .env.example .env
python3 -m venv venv
. venv/bin/activate
pip install -r requirements.txt
```

Put real values in `.env`. Keep `.env`, `data/`, and `sessions/` only on the server.

Update and restart:

```bash
cd /home/nabiyev/taxibot_prod
git pull
bash scripts/restart.sh
```

Screen commands:

```bash
screen -r taxibot_prod
screen -S taxibot_prod -X quit
tail -f data/bot.log
```
