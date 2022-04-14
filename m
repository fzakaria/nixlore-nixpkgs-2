From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 113: swaylock-1.5: 1 advisory [9.1]
Date: Thu, 14 Apr 2022 18:18:57 +0000
Message-ID: <168688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168688
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=swaylock&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=swaylock+in%3Apath&type=Code)

* [ ] [CVE-2022-26530](https://nvd.nist.gov/vuln/detail/CVE-2022-26530) CVSSv3=9.1 (nixos-21.11)

## CVE details

### CVE-2022-26530

swaylock before 1.6 allows attackers to trigger a crash and achieve unlocked access to a Wayland compositor.

-----
Scanned versions: nixos-21.11: a62ce97f92b.

Cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168688
