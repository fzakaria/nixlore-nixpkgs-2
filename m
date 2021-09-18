From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: switch from pantheon.maintainers to lib.teams.pantheon
Date: Sat, 18 Sep 2021 15:14:19 +0000
Message-ID: <138434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138434
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are both:

https://github.com/NixOS/nixpkgs/blob/a92dd171bae2db6eeff74a3d31fa99e47e793359/pkgs/applications/misc/appeditor/default.nix#L59

and

https://github.com/NixOS/nixpkgs/blob/a92dd171bae2db6eeff74a3d31fa99e47e793359/pkgs/development/compilers/vala/default.nix#L103

in Nixpkgs currently, I try to do the same thing as:
- https://github.com/NixOS/nixpkgs/pull/83975

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138434
base-commit: a92dd171bae2db6eeff74a3d31fa99e47e793359
