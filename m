From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: mutt-2.1.5: 1 advisory [5.3]
Date: Wed, 11 May 2022 09:29:40 +0000
Message-ID: <172508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172508
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=mutt&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mutt+in%3Apath&type=Code)

* [ ] [CVE-2022-1328](https://nvd.nist.gov/vuln/detail/CVE-2022-1328) CVSSv3=5.3 (nixos-21.11)

## CVE details

### CVE-2022-1328

Buffer Overflow in uudecoder in Mutt affecting all versions starting from 0.94.13 before 2.2.3 allows read past end of input line

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

Cc @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172508
