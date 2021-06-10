From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Whatsapp for linux missing glib-networking
Date: Thu, 10 Jun 2021 14:12:43 +0000
Message-ID: <126485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126485
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Whatsapp for linux shows a blank page stating "TLS/SSL support not available; install glib-networking"

**To Reproduce**
Steps to reproduce the behavior:
1. Install whatsapp for linux
2. Launch it

**Screenshots**
![Screenshot from 2021-06-10 10-04-44](https://user-images.githubusercontent.com/53281855/121539037-4baf6380-c9d3-11eb-9ed5-fedf51fa59b5.png)

**Additional context**
I installed the package using `nox` however, I doubt that has anything to do with the problem

**Notify maintainers**
@wandersoncferreira 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.876.60cce7e5e1f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.876.60cce7e5e1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126485
