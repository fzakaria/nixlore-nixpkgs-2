From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: moodle-3.11.5: 1 advisory [8.8]
Date: Thu, 31 Mar 2022 20:01:38 +0000
Message-ID: <166673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166673
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=moodle&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=moodle+in%3Apath&type=Code)

* [ ] [CVE-2022-0983](https://nvd.nist.gov/vuln/detail/CVE-2022-0983) CVSSv3=8.8 (nixos-unstable)

## CVE details

### CVE-2022-0983

An SQL injection risk was identified in Badges code relating to configuring criteria. Access to the relevant capability was limited to teachers and managers by default.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @freezeboy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166673
