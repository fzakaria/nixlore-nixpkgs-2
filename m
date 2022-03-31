From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: rtl_433-21.12: 1 advisory [5.5]
Date: Thu, 31 Mar 2022 20:07:19 +0000
Message-ID: <166691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166691
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=rtl_433&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rtl_433+in%3Apath&type=Code)

* [ ] [CVE-2022-25051](https://nvd.nist.gov/vuln/detail/CVE-2022-25051) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-25051

An Off-by-one Error occurs in cmr113_decode of rtl_433 21.12 when decoding a crafted file.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @earldouglas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166691
