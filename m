From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: cyrus-sasl-2.1.27: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 19:44:30 +0000
Message-ID: <166628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166628
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=cyrus-sasl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cyrus-sasl+in%3Apath&type=Code)

* [ ] [CVE-2022-24407](https://nvd.nist.gov/vuln/detail/CVE-2022-24407) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2022-24407

In Cyrus SASL 2.1.17 through 2.1.27 before 2.1.28, plugins/sql.c does not escape the password for a SQL INSERT or UPDATE statement.

-----
Scanned versions: nixos-unstable: 710fed5a248.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166628
