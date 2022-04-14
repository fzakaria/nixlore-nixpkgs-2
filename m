From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: vim-8.2.4350: 2 advisories [9.8]
Date: Thu, 14 Apr 2022 18:19:02 +0000
Message-ID: <168690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168690
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=vim&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vim+in%3Apath&type=Code)

* [ ] [CVE-2022-1154](https://nvd.nist.gov/vuln/detail/CVE-2022-1154) CVSSv3=9.8 (nixos-unstable)
* [ ] [CVE-2022-1160](https://nvd.nist.gov/vuln/detail/CVE-2022-1160) CVSSv3=7.8 (nixos-unstable)

## CVE details

### CVE-2022-1154

Use after free in utf_ptr2char in GitHub repository vim/vim prior to 8.2.4646.

### CVE-2022-1160

heap buffer overflow in get_one_sourceline in GitHub repository vim/vim prior to 8.2.4647.

-----
Scanned versions: nixos-unstable: ff9efb0724d.

Cc @equirosa
Cc @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168690
