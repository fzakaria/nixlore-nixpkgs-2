From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: gitit-0.13.0.0: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:15:30 +0000
Message-ID: <138664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138664
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gitit&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gitit+in%3Apath&type=Code)

* [ ] [CVE-2021-38711](https://nvd.nist.gov/vuln/detail/CVE-2021-38711) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-38711

In gitit before 0.15.0.0, the Export feature can be exploited to leak information from files.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @Profpatsch
Cc @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138664
