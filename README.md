# 🧠 One-Click Gensyn Testnet CPU Node Installer

Run your **Gensyn RL-Swarm Testnet Node** with one simple command — no manual setup, no complex steps.
This installer automatically sets up everything on a **CPU-only** system. Perfect for VPS or local Ubuntu users.

---

## ⚙️ System Requirements

| Component | Recommended                     |
| --------- | ------------------------------- |
| OS        | Ubuntu 20.04 or newer           |
| CPU       | 16+ cores                       |
| RAM       | 32GB minimum (64GB recommended) |
| Disk      | 50GB+ free space                |
| Network   | Stable internet connection      |

> Note: GPU is **not required** — this version is made for **CPU-only nodes**.

---

## 🚀 One-Line Install Command

Copy and paste this in your terminal:

```bash
bash <(curl -s https://raw.githubusercontent.com/rohitsenindia/One-Click-Gensyn-Testnet-CPU-Node-Installer/main/install.sh)
```

That’s it — the script will:

* Update your system
* Install Python, Node.js, Yarn, and required tools
* Clone the official Gensyn RL-Swarm repo
* Set up environment automatically
* Start your node in the background

When setup finishes, your node will start running and show your unique **animal name** (example: `whistling hulking armadillo`).

---

## 🧩 Optional: HuggingFace Token

If you already have a HuggingFace account, create a token here:
[https://huggingface.co/settings/tokens](https://huggingface.co/settings/tokens)

When the script asks for your token, just paste it (or press Enter to skip if you don’t have one yet).

---

## 🖥️ View or Manage Your Node

View node logs:

```bash
screen -r swarm
```

Detach (keep it running):

```
Ctrl + A + D
```

Stop the node:

```bash
screen -XS swarm quit
```

---

## 🔁 Restarting the Node

To start your node again later:

```bash
cd rl-swarm
screen -S swarm
source .venv/bin/activate
./run_rl_swarm.sh
```

Then detach again with `Ctrl + A + D`.

---

## 💾 Backup Your Node Identity

Each node has a unique identity file.
To keep your same “animal name,” back up this file:

```
~/rl-swarm/swarm.pem
```

You can safely copy it to your PC or cloud storage.
If you ever reinstall, just restore this file to the same path before running your node again.

---

## 🌐 Access Dashboard

After installation, open the Gensyn local dashboard:

```
http://localhost:3000/
```

If you’re using a VPS, make it public using localtunnel:

```bash
npm install -g localtunnel
lt --port 3000
```

It will give you a secure public link to open in your browser.

---

## 🧠 Useful Commands

Check running screen sessions:

```bash
screen -ls
```

Kill all swarm sessions:

```bash
screen -XS swarm quit
```

Free up memory (recommended after updates):

```bash
sudo apt autoremove -y && sudo apt clean
```

---

## 🛠️ Troubleshooting

**Error:** `Daemon failed to start in 15.0 seconds`
→ Increase timeout to 120s

```bash
cd rl-swarm
python3 -m venv .venv
source .venv/bin/activate
nano $(python3 -c "import hivemind.p2p.p2p_daemon as m; print(m.__file__)")
```

Find line:

```
startup_timeout: float = 15
```

Change to:

```
startup_timeout: float = 120
```

Save and exit (`Ctrl + X`, then `Y`, then Enter).

---

**Error:** `PS1 unbound variable`
Fix by adding this to the start of `.bashrc`:

```bash
echo 'case $- in *i*) ;; *) return;; esac' >> ~/.bashrc
```

---

**Error:** Low memory crash
Reduce memory use:

```bash
export PYTORCH_CUDA_ALLOC_CONF="expandable_segments:True,max_split_size_mb:128"
```

---

## 🔒 Backup Tips

To download your `swarm.pem` file from a VPS to your local PC:

```bash
sftp -P <port> user@<your-server-ip>
cd /home/ubuntu/rl-swarm
get swarm.pem
exit
```

This saves `swarm.pem` to your local directory.
Keep it safe — it’s your node’s unique identity.

---

## 🧩 Want to Update Your Node?

When an update is released, run:

```bash
screen -XS swarm quit
cd rl-swarm
git pull
screen -S swarm -dm bash -c "source .venv/bin/activate && ./run_rl_swarm.sh"
```

Your node will update and restart automatically.

---

## 🧾 License

MIT License © 2025
Created by **rohitsenindia**
