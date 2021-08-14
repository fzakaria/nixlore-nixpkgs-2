From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: radare2-5.3.1: 1 advisory [7.5]
Date: Sat, 14 Aug 2021 10:41:26 +0000
Message-ID: <133972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133972
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=radare2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=radare2+in%3Apath&type=Code)

* [ ] [CVE-2021-3673](https://nvd.nist.gov/vuln/detail/CVE-2021-3673) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-3673

A vulnerability was found in Radare2 in version 5.3.1. Improper input validation when reading a crafted LE binary can lead to resource exhaustion and DoS.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @7c6f434c
Cc @makefu
Cc @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133972
