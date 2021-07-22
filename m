From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plex: add MayNiklas to maintainers
Date: Thu, 22 Jul 2021 16:43:05 +0000
Message-ID: <131114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131114
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adding myself to maintainers for plex, because:
- I actively maintain plex (for example: https://github.com/NixOS/nixpkgs/pull/111794, https://github.com/NixOS/nixpkgs/pull/113012, https://github.com/NixOS/nixpkgs/pull/113480, https://github.com/NixOS/nixpkgs/pull/113891, https://github.com/NixOS/nixpkgs/pull/114453, https://github.com/NixOS/nixpkgs/pull/115741, https://github.com/NixOS/nixpkgs/pull/117569, https://github.com/NixOS/nixpkgs/pull/125557, https://github.com/NixOS/nixpkgs/pull/127682, https://github.com/NixOS/nixpkgs/pull/130077, https://github.com/NixOS/nixpkgs/pull/130869)
- I have an interest in seeing PR's related to plex

I don't want to create duplicate PR's by mistake.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131114
base-commit: f98bc23805c5956314f0c0359794225a2557088f
