From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: bolt-3.19.0: 1 advisory [7.5]
Date: Mon, 29 Nov 2021 14:35:32 +0000
Message-ID: <147861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147861
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bolt&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bolt+in%3Apath&type=Code)

* [ ] [CVE-2021-27367](https://nvd.nist.gov/vuln/detail/CVE-2021-27367) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-27367

Controller/Backend/FileEditController.php and Controller/Backend/FilemanagerController.php in Bolt before 4.1.13 allow Directory Traversal.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147861
