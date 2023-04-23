From: "tmnvanderberg" <tmnvanderberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CS:GO on steam fails to join game: "VAC was unable to verify your game session"
Date: Sun, 23 Apr 2023 11:58:41 +0000
Message-ID: <227791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227791
X-GitHub-Login: tmnvanderberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since a few days, I can't join any game in cs:go. I haven't changed anything in my configuration and my account is not banned.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open steam
2. launch cs go
3. try to join any game

a popup appears: "vac was unable to verify your game session"

### Expected behavior
It's possible to join the game.

### Screenshots
![image](https://user-images.githubusercontent.com/3397413/233838161-01d6c6af-3d2b-425c-818e-02a0d0d33bf7.png)

### Additional context
- Tried to re-install the game, re-install steam, manually delete ~/.steam to no avail

### Notify maintainers
@jagajaga 
@jonringer 

### Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre467500.8f40f2f90b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(tmn): `"nixos-22.05, nixos-22.05-22.05, nixpkgs"`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/home/tmn/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227791
