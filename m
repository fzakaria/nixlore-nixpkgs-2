From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Mon, 09 Oct 2023 00:34:54 +0000
Message-ID: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `winhelpcgi` #270123
- [ ] `tetex` #270107
- [x] `ploticus` #270146
- [x] `pngtoico` #269020
- [x] `sng` #269022
- [x] `extremetuxracer` #270174
- [ ] `speed_dreams` #270194
- [x] `voxelands` #269024
- [x] `xsane` #270223

If the override is still necessary then move it directly to the `default.nix` with a comment about why.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259879
