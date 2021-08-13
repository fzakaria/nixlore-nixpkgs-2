From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma system monitor bot showing any measurements
Date: Fri, 13 Aug 2021 15:53:55 +0000
Message-ID: <133782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133782
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
System monitor shows list of apps but not graphs of resource usage

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to Plasma 5.22
2. Run `systemmonitor`


### Expected behavior
CPU, memory and other resource usage graphs are shown

### Screenshots
![image](https://user-images.githubusercontent.com/6931743/129385552-27a925e0-8806-43d1-9aee-0c7c4b21e112.png)

### Notify maintainers
@ttuegel @nyanloutre

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/v7g142952hmz1ss1cpbp38n6xp6q28jk-source`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: plasma-systemmonitor
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133782
