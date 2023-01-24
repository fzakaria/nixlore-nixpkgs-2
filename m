From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vvave: icons missing
Date: Tue, 24 Jan 2023 18:41:12 +0000
Message-ID: <212473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212473
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In vvave every icons other than the minimize, maximize and close icons are missing/invisible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vvave
2. Launch vvave

### Expected behavior
No icon is missing.

### Screenshots
![image](https://user-images.githubusercontent.com/81317317/214379990-631cef7a-9cb9-4c63-8828-fafe5d71dc9e.png)

### Notify maintainers
@onny 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230120.5ed4819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(annaaurora): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212473
