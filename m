From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: belle-sip-4.5.14: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:15:12 +0000
Message-ID: <138648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138648
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=belle-sip&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=belle-sip+in%3Apath&type=Code)

* [ ] [CVE-2021-33056](https://nvd.nist.gov/vuln/detail/CVE-2021-33056) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-33056

Belledonne Belle-sip before 4.5.20, as used in Linphone and other products, can crash via an invalid From header in a SIP message.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @jluttine

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138648
