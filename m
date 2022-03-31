From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: radare2-5.6.4: 2 advisories [7.8]
Date: Thu, 31 Mar 2022 20:07:17 +0000
Message-ID: <166690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166690
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=radare2&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=radare2+in%3Apath&type=Code)

* [ ] [CVE-2022-1031](https://nvd.nist.gov/vuln/detail/CVE-2022-1031) CVSSv3=7.8 (nixos-unstable)
* [ ] [CVE-2022-0849](https://nvd.nist.gov/vuln/detail/CVE-2022-0849) CVSSv3=5.5 (nixos-unstable)

## CVE details

### CVE-2022-1031

Use After Free in op_is_set_bp in GitHub repository radareorg/radare2 prior to 5.6.6.

### CVE-2022-0849

Use After Free in r_reg_get_name_idx in GitHub repository radareorg/radare2 prior to 5.6.6.

-----
Scanned versions: nixos-unstable: 710fed5a248.

Cc @7c6f434c
Cc @arkivm
Cc @makefu
Cc @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166690
