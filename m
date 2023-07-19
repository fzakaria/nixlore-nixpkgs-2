From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb_6 broken on unstable
Date: Wed, 19 Jul 2023 12:14:43 +0000
Message-ID: <244336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244336
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently `mongodb_6` is broken on unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mongodb
2. see log output

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/5053729/91735cda-9aca-474f-8cb2-193d92f7dbfd)

### Notify maintainers
@bluescreen303
@offline
@cstrahan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244336
