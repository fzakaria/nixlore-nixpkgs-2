From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: Fix github account names/ids
Date: Mon, 13 Feb 2023 15:37:13 +0000
Message-ID: <216175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- cust0dian is now known on github as @cust0dian-old @cust0dian.
- davsanchez is now known on github as @DavSanchez.
- luxferresum is now known on github as @luxzeitlos.
- benesim is now known on github as @BeneSim.
- DPDmancul has no github handle @DPDmancul
- maxwell-lt is now known on github as @Maxwell-lt.
- paddygord is now known on github as @avaunit02.
- ewok is now known on github as @ewok-old @ewok.
- nrhelmi is now known on github as @NRHelmi.
- elnudev is now known on github as @ElnuDev.
- jkarlson is now known on github as @ethorsoe.
- Zebreus is now known on github as @zebreus.
- vtrf is now known on github as @ratsclub.
- loveisgrief has no github handle @LoveIsGrief
- sno2wman is now known on github as @SnO2WMaN.
- kidsan is now known on github as @Kidsan.
- harrisonthorne is now known on github as @muni-corn.
- teozkr is now known on github as @nightkr.
- 0xb10c is now known on github as @0xB10C.
- NekomimiScience is now known on github as @ScarletHg.
- tonyshkurenko is now known on github as @antonshkurenko.
- notbandali is now known on github as @bandali0.
- Shrimpram is now known on github as @shrimpram.
- munksgaard is now known on github as @Munksgaard.
- MonAaraj is now known on github as @ribosomerocker.
- uthar is now known on github as @Uthar.

###### Description of changes

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216175
base-commit: 3865c1767bb117eebdd233e0e56b82b66c828dce
