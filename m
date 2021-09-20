From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: alpine-2.24: 1 advisory [5.9]
Date: Mon, 20 Sep 2021 13:15:11 +0000
Message-ID: <138647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138647
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=alpine&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=alpine+in%3Apath&type=Code)

* [ ] [CVE-2021-38370](https://nvd.nist.gov/vuln/detail/CVE-2021-38370) CVSSv3=5.9 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38370

In Alpine through 2.24, untagged responses from an IMAP server are accepted before STARTTLS.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138647
