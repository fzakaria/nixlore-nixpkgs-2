From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: vim-8.2.3451: 3 advisories [7.8]
Date: Tue, 14 Dec 2021 14:04:41 +0000
Message-ID: <150709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150709
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vim&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vim+in%3Apath&type=Code)

* [ ] [CVE-2021-3984](https://nvd.nist.gov/vuln/detail/CVE-2021-3984) CVSSv3=7.8 (nixos-21.05, nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-4019](https://nvd.nist.gov/vuln/detail/CVE-2021-4019) CVSSv3=7.8 (nixos-21.05, nixos-21.11, nixos-unstable)
* [ ] [CVE-2021-4069](https://nvd.nist.gov/vuln/detail/CVE-2021-4069) CVSSv3=7.8 (nixos-21.05, nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-3984

vim is vulnerable to Heap-based Buffer Overflow

### CVE-2021-4019

vim is vulnerable to Heap-based Buffer Overflow

### CVE-2021-4069

vim is vulnerable to Use After Free

-----
Scanned versions: nixos-21.05: 3b422991781; nixos-21.11: 573095944e7; nixos-unstable: b0bf5f888d3.

Cc @equirosa
Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150709
