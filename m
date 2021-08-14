From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: mattermost-5.32.1: 1 advisory [6.1]
Date: Sat, 14 Aug 2021 10:41:15 +0000
Message-ID: <133963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133963
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37859](https://nvd.nist.gov/vuln/detail/CVE-2021-37859) CVSSv3=6.1 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-37859

Fixed a bypass for a reflected cross-site scripting vulnerability affecting OAuth-enabled instances of Mattermost.

-----
Scanned versions: nixos-21.05: ad6e733d633; nixos-unstable: 4138cbd913f.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133963
