From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: set meta.mainProgram for packages teams.pantheon.members maintain
Date: Wed, 03 Nov 2021 10:52:40 +0000
Message-ID: <144416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144416
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up of https://github.com/NixOS/nixpkgs/pull/143285

###### Motivation for this change

Make `nix run` work (Almost all Pantheon related packages follow RDNN scheme for executable name).

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144416
base-commit: 19a7f6b0599c900632c480d11170459e65c0aa53
