From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Thu, 03 Jun 2021 18:11:31 +0000
Message-ID: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In Plasma Desktop, there is a settings menu to configure network connections. You can access it through the little button from the Wi-Fi pop-up (1) or an entry in the system settings (2), but neither one actually opens the page on my system.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to open Network connections page through one of the methods.

**Expected behavior**
Network connections page opening.

**Screenshots**
(1) ![image](https://user-images.githubusercontent.com/73712874/120691946-6b143100-c4a7-11eb-92a9-b49a8ded696e.png)

(2) ![image](https://user-images.githubusercontent.com/73712874/120691710-15d81f80-c4a7-11eb-8757-4e6649d1cfa0.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@ttuegel @nyanloutre

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.650.eaba7870ffc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.05.650.eaba7870ffc, unstable-21.11pre292748.6933d068c5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125545
