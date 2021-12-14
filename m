From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: mattermost-5.37.2: 1 advisory [7.5]
Date: Tue, 14 Dec 2021 13:53:50 +0000
Message-ID: <150687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150687
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mattermost&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mattermost+in%3Apath&type=Code)

* [ ] [CVE-2021-37861](https://nvd.nist.gov/vuln/detail/CVE-2021-37861) CVSSv3=7.5 (nixos-21.11, nixos-unstable)

## CVE details

### CVE-2021-37861

Mattermost 6.0.2 and earlier fails to sufficiently sanitize user's password in audit logs when user creation fails.

-----
Scanned versions: nixos-21.11: 573095944e7; nixos-unstable: b0bf5f888d3.

Cc @fpletz
Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150687
