From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: fossil-2.15.1: 1 advisory [7.5]
Date: Fri, 30 Jul 2021 19:27:19 +0000
Message-ID: <132117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132117
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=fossil&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=fossil+in%3Apath&type=Code)

* [ ] [CVE-2021-36377](https://nvd.nist.gov/vuln/detail/CVE-2021-36377) CVSSv3=7.5 (nixos-unstable)

## CVE details

### CVE-2021-36377

Fossil before 2.14.2 and 2.15.x before 2.15.2 often skips the hostname check during TLS certificate validation.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

Cc @maggesi
Cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132117
