From: "kevung" <kevung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Fri, 12 Mar 2021 20:54:03 +0000
Message-ID: <116100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100
X-GitHub-Login: kevung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New version of Cockatrice

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Launched Cockatrice after local install with nix-env -f . -iA cockatrice in a clone of nixpkgs
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116100
base-commit: e5deabe68b7f85467d2f8519efe1daabbd9a86b5
