From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grocy forced to run nginx
Date: Mon, 07 Mar 2022 08:18:05 +0000
Message-ID: <163113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163113
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If i enable the module/service it force me to use nginx - during I have already an caddyserver running ....

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
An switch to deactivate nginx.
Maybe add support for caddyserver (like in [jitsi-meet](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/web-apps/jitsi-meet.nix))

### Screenshots

### Additional context

### Notify maintainers

@ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163113
