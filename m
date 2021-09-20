From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: brave-1.25.68: 1 advisory [6.1]
Date: Mon, 20 Sep 2021 13:15:14 +0000
Message-ID: <138650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138650
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=brave&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=brave+in%3Apath&type=Code)

* [ ] [CVE-2021-22929](https://nvd.nist.gov/vuln/detail/CVE-2021-22929) CVSSv3=6.1 (nixos-21.05)

## CVE details

### CVE-2021-22929

An information disclosure exists in Brave Browser Desktop prior to version 1.28.62, where logged warning messages that included timestamps of connections to V2 onion domains in tor.log.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @jefflabonte
Cc @nasirhm
Cc @rht
Cc @uskudnik

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138650
