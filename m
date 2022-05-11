From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: zoneminder-1.36.10: 1 advisory [9.8]
Date: Wed, 11 May 2022 09:40:36 +0000
Message-ID: <172530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172530
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=zoneminder&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zoneminder+in%3Apath&type=Code)

* [ ] [CVE-2022-29806](https://nvd.nist.gov/vuln/detail/CVE-2022-29806) CVSSv3=9.8 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-29806

ZoneMinder before 1.36.13 allows remote code execution via an invalid language. Ability to create a debug log file at an arbitrary pathname contributes to exploitability.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1; nixos-unstable: f419dc5763c.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172530
