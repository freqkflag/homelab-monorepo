AGENT.md (Master Control)
Status: Canonical Source
Hierarchy: [Mac mini (Control/Registry)] → [PVE Host (Execution/Runtime)]

1. The System Work Tree
This tree defines the operational flow for all agent-based work.
MAC MINI (Control Plane)
│
├── Project Directory: ~/homelab/
│   ├── AGENT.md (THIS FILE - Master)
│   ├── .env (Global secrets)
│   └── scripts/
│       ├── sync-to-pve.sh
│       └── remote-exec.sh
│
├── Connectivity Layer (SSH)
│   ├── Jump: 192.168.12.127 (pve)
│   └── Tunneling: -L 8006:localhost:8006 (Proxmox UI)
│
└── PVE HOST (Execution Plane / 192.168.12.127)
    ├── /root/AGENT.md (Secondary / Mirror)
    ├── CT 100: Cloudflared (Ingress)
    ├── CT 101: NPM (Proxy)
    ├── CT 102: Docker (Apps: Homepage, Arcane, Uptime, Infisical)
    ├── CT 103: Obot (MCP Gateway)
    ├── CT 104: Forgejo (Git)
    └── CT 106: PVE Scripts

2. Operational Hierarchy & Guardrails
•	Source of Truth: The Mac mini ~/homelab/AGENT.md is the only file that may be edited.
•	Synchronization: After every change, the agent MUST run: scp ~/homelab/AGENT.md <user>@192.168.12.127:/root/AGENT.md.
•	Discovery Rule: Never assume the homelab state. Before taking action, run: ssh <user>@192.168.12.127 "pct list && df -h".

3. Merged Service Registry
Service	CT	IP:Port	Public URL	Status
Cloudflared	100	—	*.cultofjoey.com	Running
NPM	101	.101:80/443	npm.cultofjoey.com	Running
Homepage	102	.102:3000	homepage.cultofjoey.com	Running
Arcane	102	.102:3552	arcane.cultofjoey.com	Running
Uptime Kuma	102	.102:3001	uptime.cultofjoey.com	Running
Infisical	102	.102:8080	secrets.cultofjoey.com	Running
Obot MCP	103	.103:8080	mcp.cultofjoey.com	Running
Forgejo	104	.104:3000	git.cultofjoey.com	Running
PVE Scripts	106	.106:3000	pve-helper.cultofjoey.com	Running

4. Maintenance & Connectivity Workflow
	1.	Stage: Edit this AGENT.md on your Mac.
	2.	Verify SSH Path: ssh -q <user>@192.168.12.127 exit (returns 0 if healthy).
	3.	Sync: Execute the sync command.
	4.	Confirm: Verify the remote file via ssh <user>@192.168.12.127 "cat /root/AGENT.md".