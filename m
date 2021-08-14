From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: djv-2.0.8-unstable-2021-07-31: 1 advisory [9.8]
Date: Sat, 14 Aug 2021 10:41:01 +0000
Message-ID: <133950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133950
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=djv&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=djv+in%3Apath&type=Code)

* [ ] [CVE-2020-28464](https://nvd.nist.gov/vuln/detail/CVE-2020-28464) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2020-28464

This affects the package djv before 2.1.4. By controlling the schema file, an attacker can run arbitrary JavaScript code on the victim machine.

-----
Scanned versions: nixos-unstable: 4138cbd913f.

Cc @blitz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133950
