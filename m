From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: eclair-0.6.2: 1 advisory [9.4]
Date: Mon, 29 Nov 2021 14:35:41 +0000
Message-ID: <147868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147868
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=eclair&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=eclair+in%3Apath&type=Code)

* [ ] [CVE-2021-41591](https://nvd.nist.gov/vuln/detail/CVE-2021-41591) CVSSv3=9.4 (nixos-unstable)

## CVE details

### CVE-2021-41591

ACINQ Eclair before 0.6.3 allows loss of funds because of dust HTLC exposure.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147868
