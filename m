From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: moodle-3.11.4: 1 advisory [4.3]
Date: Wed, 11 May 2022 09:29:34 +0000
Message-ID: <172506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172506
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=moodle&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=moodle+in%3Apath&type=Code)

* [ ] [CVE-2022-0984](https://nvd.nist.gov/vuln/detail/CVE-2022-0984) CVSSv3=4.3 (nixos-21.11)

## CVE details

### CVE-2022-0984

Users with the capability to configure badge criteria (teachers and managers by default) were able to configure course badges with profile field criteria, which should only be available for site badges.

-----
Scanned versions: nixos-21.11: 3c5ae9be1f1.

Cc @freezeboy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172506
