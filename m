From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: bingrep-0.8.5: 1 advisory [7.5]
Date: Fri, 18 Feb 2022 15:20:51 +0000
Message-ID: <160636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160636
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bingrep&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bingrep+in%3Apath&type=Code)

* [ ] [CVE-2021-39480](https://nvd.nist.gov/vuln/detail/CVE-2021-39480) CVSSv3=7.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-39480

Bingrep v0.8.5 was discovered to contain a memory allocation failure which can cause a Denial of Service (DoS).

-----
Scanned versions: nixos-21.11: 2128d0aa28e; nixos-unstable: 5aaed40d22f.

Cc @minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160636
