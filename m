From: "kevung" <kevung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cockatrice: 2.7.5 -> 2.8.0
Date: Mon, 08 Feb 2021 13:42:00 +0000
Message-ID: <112398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112398
X-GitHub-Login: kevung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update of Cockatrice to Release 2.8.0
https://github.com/Cockatrice/Cockatrice/tree/2021-01-26-Release-2.8.0

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Launched Cockatrice after local install with nix-env -f . -iA cockatrice in a clone of nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112398
base-commit: 9d8d0e66e09595e82121d4f5cf5083e8c1b29ee3
