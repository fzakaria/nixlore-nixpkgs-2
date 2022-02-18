From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 111: calibre-web-0.6.14: 6 advisories [9.8]
Date: Fri, 18 Feb 2022 15:20:56 +0000
Message-ID: <160638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160638
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=calibre-web&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=calibre-web+in%3Apath&type=Code)

* [ ] [CVE-2021-4171](https://nvd.nist.gov/vuln/detail/CVE-2021-4171) CVSSv3=9.8 (nixos-unstable)
* [ ] [CVE-2022-0339](https://nvd.nist.gov/vuln/detail/CVE-2022-0339) CVSSv3=9.8 (nixos-unstable)
* [ ] [CVE-2021-4164](https://nvd.nist.gov/vuln/detail/CVE-2021-4164) CVSSv3=8.8 (nixos-unstable)
* [ ] [CVE-2022-0273](https://nvd.nist.gov/vuln/detail/CVE-2022-0273) CVSSv3=6.5 (nixos-unstable)
* [ ] [CVE-2022-0352](https://nvd.nist.gov/vuln/detail/CVE-2022-0352) CVSSv3=6.1 (nixos-unstable)
* [ ] [CVE-2021-4170](https://nvd.nist.gov/vuln/detail/CVE-2021-4170) CVSSv3=5.4 (nixos-unstable)

## CVE details

### CVE-2021-4171

calibre-web is vulnerable to Business Logic Errors

### CVE-2022-0339

Server-Side Request Forgery (SSRF) in Pypi calibreweb prior to 0.6.16.

### CVE-2021-4164

calibre-web is vulnerable to Cross-Site Request Forgery (CSRF)

### CVE-2022-0273

Improper Access Control in Pypi calibreweb prior to 0.6.16.

### CVE-2022-0352

Cross-site Scripting (XSS) - Reflected in Pypi calibreweb prior to 0.6.16.

### CVE-2021-4170

calibre-web is vulnerable to Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting')

-----
Scanned versions: nixos-unstable: 5aaed40d22f.

Cc @pborzenkov

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160638
