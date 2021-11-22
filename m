From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Codeowners: update teams and add entry for GNOME
Date: Mon, 22 Nov 2021 00:32:43 +0000
Message-ID: <146951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146951
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Alas, we need to manually keep our teams in sync with this file. See #124085. Also added an entry for GNOME and the extensions.

- @saschagrunert, @adisbladis, @vdemeester: Heads up, you just got added to the file.
- @jtojnar, @hedning: I added the GNOME team to `/pkgs/desktops/gnome` and myself for `/pkgs/desktops/gnome/extensions`. 
- @NixOS/darwin-maintainers: You are the only team left whose entries are broken. This affects `/pkgs/stdenv/darwin` and `/pkgs/os-specific/darwin`. I did not want to add over 30 people to the list, so please deal with this in a separate PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146951
base-commit: 7bee9b54bcf3d1c5fc9e84ff4b5475125f3f7c19
