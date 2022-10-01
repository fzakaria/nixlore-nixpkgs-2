From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: Nushell configuration
Date: Sat, 01 Oct 2022 09:24:19 +0000
Message-ID: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a `programs.nushell` module that allows to configure nushell, similar to how `programs.fish` from [`nixos/modules/programs/fish.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/programs/fish.nix) does it.

As I understand it this would also be a precondition to allowing other modules, like [`nixos/modules/programs/starship.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/programs/starship.nix), to set up a default configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193880
