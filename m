From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox: 81.0.2 -> 82, firefox-esr: 78.3.1esr -> 78.4.0esr
Date: Tue, 20 Oct 2020 14:05:50 +0000
Message-ID: <101178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101178
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

https://www.mozilla.org/en-US/firefox/82.0/releasenotes/ (https://www.mozilla.org/en-US/security/advisories/mfsa2020-45/) & https://www.mozilla.org/en-US/firefox/78.4.0/releasenotes/ (https://www.mozilla.org/en-US/security/advisories/mfsa2020-46/)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101178
base-commit: a7e87bdd5834cb1da0247848506cc5e7899b6551
