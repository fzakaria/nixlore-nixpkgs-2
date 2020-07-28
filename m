From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icons missing from Inkscape
Date: Tue, 28 Jul 2020 13:56:20 +0000
Message-ID: <94080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94080
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

There's a problem displaying almost all the icons in Inkscape. See attached screenshot.

**To Reproduce**

1. Install Inkscape from the 20.03 channel.
2. Start Inkscape

**Expected behavior**

There's actual icons showing in the application.

**Screenshots**

![Inkscape](https://user-images.githubusercontent.com/38804798/88673904-6f362c00-d0e9-11ea-960f-ae916839b7bc.png)

**Additional context**

Installed _Inkscape_ by adding it to Home Manager's `home.packages` list.

**Notify maintainers**

@jtojnar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10-201.fc32.x86_64, Fedora, 32 (Thirty Two)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(alo): `"home-manager-20.03, nixpkgs-20.09pre234801.1facbd61b17"`
 - nixpkgs: `/home/alo/.nix-defexpr/channels/nixpkgs`
```
```
KDE Plasma Version: 5.18.5
KDE Frameworks Version: 5.70.0
Qt Version: 5.14.2
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94080
