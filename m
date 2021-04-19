From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox: 87.0 -> 88.0; firefox-esr: 78.9.0esr -> 78.10.0esr
Date: Mon, 19 Apr 2021 12:02:01 +0000
Message-ID: <119862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/88.0/releasenotes/
https://www.mozilla.org/en-US/firefox/78.10.0/releasenotes/

https://www.mozilla.org/en-US/security/advisories/mfsa2021-16/
https://www.mozilla.org/en-US/security/advisories/mfsa2021-15/

###### Things done

- Tested on
  - [x] x86_64, X11
  - [x] x86_64, Wayland
  - [ ] aarch64, X11
  - [ ] aarch64, Wayland
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119862
base-commit: abf3a8af7c387f8392c92501c81080655c21166e
