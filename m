From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Maintain poetry2nix within nixpkgs
Date: Thu, 02 Mar 2023 01:04:56 +0000
Message-ID: <219087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219087
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good if this were part of nixpkgs itself, rather than [maintained separately](https://github.com/NixOS/nixpkgs/blob/10e51cdc0456f1d5c8a00f026c384f0e81126538/pkgs/development/tools/poetry2nix/poetry2nix/README.md), to make sure it keeps working with newer Python packages and doesn't require a separate release process. More people would also be able to contribute directly.

**Project description**

From the [web site](https://github.com/nix-community/poetry2nix/): poetry2nix turns [Poetry](https://python-poetry.org/) projects into Nix derivations without the need to actually write Nix expressions. It does so by parsing pyproject.toml and poetry.lock and converting them to Nix derivations on the fly.

**Metadata**

* homepage URL: https://github.com/nix-community/poetry2nix/
* source URL: https://github.com/nix-community/poetry2nix/
* license: MIT
* platforms: Any

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219087
