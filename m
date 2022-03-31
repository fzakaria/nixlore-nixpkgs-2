From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: bento4-1.6.0-639: 1 advisory [8.1]
Date: Thu, 31 Mar 2022 19:44:05 +0000
Message-ID: <166617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166617
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bento4&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bento4+in%3Apath&type=Code)

* [ ] [CVE-2022-27607](https://nvd.nist.gov/vuln/detail/CVE-2022-27607) CVSSv3=8.1 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-27607

Bento4 1.6.0-639 has a heap-based buffer over-read in the AP4_HvccAtom class, a different issue than CVE-2018-14531.

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

Cc @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166617
