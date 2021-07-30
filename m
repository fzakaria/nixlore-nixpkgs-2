From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: bat-0.18.1: 1 advisory [7.8]
Date: Fri, 30 Jul 2021 19:27:08 +0000
Message-ID: <132106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132106
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bat&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bat+in%3Apath&type=Code)

* [ ] [CVE-2021-36753](https://nvd.nist.gov/vuln/detail/CVE-2021-36753) CVSSv3=7.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36753

sharkdp BAT before 0.18.2 executes less.exe from the current working directory.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @dywedir
Cc @lilyball
Cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132106
