From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.09] firefox: 86.0.1 -> 87.0
Date: Tue, 23 Mar 2021 15:07:52 +0000
Message-ID: <117363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backports #117233

###### Things done

- [x] Completed `nixos/tests/firefox.nix`
- Tested on
  - [ ] x86_64 Linux X11
  - [x] x86_64 Linux Wayland & Pipewire
  - [ ] aarch64 Linux X11
  - [ ] aarch64 Linux Wayland & Pipewire

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117363
base-commit: eb73dded7d168750c08ee2d697de4bb15dbb01d8
