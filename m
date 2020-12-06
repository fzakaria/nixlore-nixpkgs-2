From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] qt5: 5.15.0 -> 5.15.2
Date: Sun, 06 Dec 2020 23:35:26 +0000
Message-ID: <106118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106118
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See commit messages.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] executed cutebrowser with the new Qt build.
- [X] executed the `plasma5` NixOS test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106118
base-commit: 0d0d05f7d22d612162d184222cc668ec12d7a6ff
