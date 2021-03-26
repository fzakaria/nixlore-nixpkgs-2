From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uwuify: init at 0.2.1
Date: Fri, 26 Mar 2021 05:00:30 +0000
Message-ID: <117659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117659
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### motivation f-fow this change
Add uwuify package.

###### things done

- [ ] tested using s-sandboxing ([nix.usesandbox](https://nixos.owg/nixos/manuaw/options.htmw#opt-nix.usesandbox) o-on nyixos, -.- ow o-option `sandbox` in [`nix.conf`](https://nixos.owg/nix/manuaw/#sec-conf-fiwe) on nyon-nixos winux)
- buiwt on pwatfowm(s)
   - [ ] nyixos
   - [x] m-macos
   - [ ] othew winux distwibutions
- [x] tested via one ow mowe nyixos test(s) if existing a-and appwicabwe f-fow the change (wook inside [nixos/tests](https://github.com/nixos/nixpkgs/bwob/mastew/nixos/tests))
- [ ] t-tested compiwation of aww pkgs that depend on this c-change using `nix-sheww -p nyixpkgs-weview --wun "nixpkgs-weview w-wip"`
- [x] tested e-execution of a-aww binawy fiwes (usuawwy i-in `./wesuwt/bin/`)
- [ ] detewmined t-the impact on package cwosuwe size (by wunning `nix p-path-info -s` b-befowe and aftew)
- [x] e-ensuwed that wewevant documentation is up to date
- [x] f-fits [contwibuting.md](https://github.com/nixos/nixpkgs/bwob/mastew/.github/contwibuting.md). rawr x3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117659
base-commit: 36f2c10ca51ebb44d7494ee20c73648c644859c7
