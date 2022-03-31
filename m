From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: peertube-4.1.1: 2 advisories [7.5]
Date: Thu, 31 Mar 2022 20:07:01 +0000
Message-ID: <166683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166683
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=peertube&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=peertube+in%3Apath&type=Code)

* [ ] [CVE-2022-0133](https://nvd.nist.gov/vuln/detail/CVE-2022-0133) CVSSv3=7.5 (nixos-21.11, nixos-unstable)
* [ ] [CVE-2022-0508](https://nvd.nist.gov/vuln/detail/CVE-2022-0508) CVSSv3=5.3 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2022-0133

peertube is vulnerable to Improper Access Control

### CVE-2022-0508

Server-Side Request Forgery (SSRF) in GitHub repository chocobozzz/peertube prior to f33e515991a32885622b217bf2ed1d1b0d9d6832

-----
Scanned versions: nixos-21.11: efea022d6fe; nixos-unstable: 710fed5a248.

Cc @immae
Cc @izorkin
Cc @matthiasbeyer
Cc @mohe2015
Cc @stevenroose

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166683
