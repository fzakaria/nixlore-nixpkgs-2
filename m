From: "fbewivpjsbsby" <fbewivpjsbsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lollypop similar artists list items less
Date: Wed, 10 May 2023 06:32:06 +0000
Message-ID: <231018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231018
X-GitHub-Login: fbewivpjsbsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lollypop similar artists list items less.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Open Lollypop and search a artist name. (not necessary)
1. Click a artist.
2. Click three dots and similar artists in popup menu.
3. Wait and see less artists show.

### Expected behavior
Like flatpak show more artists.

### Screenshots
nixpkgs only show 1 artist.
![](https://github.com/NixOS/nixpkgs/assets/132867585/764ba288-22b8-4feb-adb0-3a93c7af6421)
flatpak show many artists.
![](https://github.com/NixOS/nixpkgs/assets/132867585/9e7e8535-dda4-4d29-81d2-16afcd70069d)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@lovesegfault @zendo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231018
