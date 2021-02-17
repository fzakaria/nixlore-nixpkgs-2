From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adb-shell: 0.3.0 -> 0.3.1
Date: Wed, 17 Feb 2021 11:34:11 +0000
Message-ID: <113393.c780496054@nixpkgs.nixlore.dev>
In-Reply-To: <113393@nixpkgs.nixlore.dev>
References: <113393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113393#issuecomment-780496054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113393` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- python37Packages.adb-shell
- python37Packages.androidtv
- python38Packages.adb-shell
- python38Packages.androidtv
- python39Packages.adb-shell
- python39Packages.androidtv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.adb-shell:

Unused argument: `python`.
Near pkgs/development/python-modules/adb-shell/default.nix:12:3:
```
   |
12 | , python
   |   ^
```
python37Packages.androidtv:

Unused argument: `python`.
Near pkgs/development/python-modules/androidtv/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
python38Packages.adb-shell:

Unused argument: `python`.
Near pkgs/development/python-modules/adb-shell/default.nix:12:3:
```
   |
12 | , python
   |   ^
```
python38Packages.androidtv:

Unused argument: `python`.
Near pkgs/development/python-modules/androidtv/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
python39Packages.adb-shell:

Unused argument: `python`.
Near pkgs/development/python-modules/adb-shell/default.nix:12:3:
```
   |
12 | , python
   |   ^
```
python39Packages.androidtv:

Unused argument: `python`.
Near pkgs/development/python-modules/androidtv/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
