From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: ndpi-3.4: 1 advisory [8.8]
Date: Fri, 30 Jul 2021 19:34:16 +0000
Message-ID: <132144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132144
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ndpi&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ndpi+in%3Apath&type=Code)

* [ ] [CVE-2021-36082](https://nvd.nist.gov/vuln/detail/CVE-2021-36082) CVSSv3=8.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-36082

ntop nDPI 3.4 has a stack-based buffer overflow in processClientServerHello.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @takikawa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132144
