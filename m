From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: libde265-1.0.8: 1 advisory [9.8]
Date: Wed, 11 May 2022 09:24:09 +0000
Message-ID: <172496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172496
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libde265&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libde265+in%3Apath&type=Code)

* [ ] [CVE-2022-1253](https://nvd.nist.gov/vuln/detail/CVE-2022-1253) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-1253

Heap-based Buffer Overflow in GitHub repository strukturag/libde265 prior to and including 1.0.8. The fix is established in commit 8e89fe0e175d2870c39486fdd09250b230ec10b8 but does not yet belong to an official release.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

Cc @gebner

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172496
