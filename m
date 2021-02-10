From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] electron_11: 11.2.1 -> 11.2.3 & electron_10: 10.3.0 -> 10.3.2 & electron_9: 9.4.1 -> 9.4.3
Date: Wed, 10 Feb 2021 07:19:31 +0000
Message-ID: <112623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112623
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/electron/electron/releases/tag/v9.4.2
https://github.com/electron/electron/releases/tag/v9.4.3    

https://github.com/electron/electron/releases/tag/v10.3.1
https://github.com/electron/electron/releases/tag/v10.3.2

https://github.com/electron/electron/releases/tag/v11.2.2
https://github.com/electron/electron/releases/tag/v11.2.3

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112623
base-commit: a40939b6aec6feedb2e63b2c32c046ffc786d3c4
