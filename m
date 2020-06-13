From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.path-io: Instability in cabal2nix hash?
Date: Sat, 13 Jun 2020 20:24:55 +0000
Message-ID: <90255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90255
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The hydra built for `haskellPackages.path-io` fails with a hash mismatch for the sources.

https://hydra.nixos.org/build/121987969/nixlog/1

@peti How can something like that happen? Does that automatically get fixed by a hackage2nix update?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90255
