From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zathura` fails to build
Date: Thu, 18 Aug 2022 16:05:30 +0000
Message-ID: <187305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187305
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
`nix build .#zathura` on Nixpkgs unstable small, commit hash `6e665c4e29613872fb48c4b645aed0c28fb93702` (`x86 linux`).

### Build log
[zathura.log](https://github.com/NixOS/nixpkgs/files/9375515/zathura.log)

### Additional context
There is an upstream bug report, but it has not been addressed yet: https://git.pwmt.org/pwmt/zathura-pdf-mupdf/-/issues/29.

### Notify maintainers
@cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187305
