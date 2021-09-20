From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: gifsicle-1.92: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:15:29 +0000
Message-ID: <138663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138663
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gifsicle&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gifsicle+in%3Apath&type=Code)

* [ ] [CVE-2020-19752](https://nvd.nist.gov/vuln/detail/CVE-2020-19752) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2020-19752

The find_color_or_error function in gifsicle 1.92 contains a NULL pointer dereference.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138663
