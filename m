From: "kstrafe" <kstrafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webex: Wrap application for wayland
Date: Tue, 07 Mar 2023 11:56:33 +0000
Message-ID: <219974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219974
X-GitHub-Login: kstrafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Otherwise unable to enter the SSO login screen on wayland

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219974
base-commit: 95d880e0351edc0f2c702c190799e1f32f3611ea
