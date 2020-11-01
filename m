From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09: gnome-terminal does not start
Date: Sun, 01 Nov 2020 15:34:46 +0000
Message-ID: <102358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102358
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to start `gnome-terminal` from my `i3+xfce` desktop upgraded from 20.03, I get (e.g. when starting it from `urxvt`):

```
Error constructing proxy for org.gnome.Terminal:/org/gnome/Terminal/Factory0: Error calling StartServiceByName for org.gnome.Terminal: Unit gnome-terminal-server.service not found.
```

and no terminal appears.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102358
