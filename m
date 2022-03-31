From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: libpano13-2.9.20: 1 advisory [9.1]
Date: Thu, 31 Mar 2022 20:01:12 +0000
Message-ID: <166663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166663
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libpano13&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libpano13+in%3Apath&type=Code)

* [ ] [CVE-2021-33293](https://nvd.nist.gov/vuln/detail/CVE-2021-33293) CVSSv3=9.1 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-33293

Panorama Tools libpano13 v2.9.20 was discovered to contain an out-of-bounds read in the function panoParserFindOLine() in parser.c.

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166663
