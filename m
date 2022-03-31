From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: gogs-0.12.3: 3 advisories [9.1]
Date: Thu, 31 Mar 2022 19:55:39 +0000
Message-ID: <166647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166647
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=gogs&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gogs+in%3Apath&type=Code)

* [ ] [CVE-2022-0871](https://nvd.nist.gov/vuln/detail/CVE-2022-0871) CVSSv3=9.1 (nixos-21.11)
* [ ] [CVE-2022-0415](https://nvd.nist.gov/vuln/detail/CVE-2022-0415) CVSSv3=8.8 (nixos-21.11)
* [ ] [CVE-2022-0870](https://nvd.nist.gov/vuln/detail/CVE-2022-0870) CVSSv3=5.3 (nixos-21.11)

## CVE details

### CVE-2022-0871

Improper Authorization in GitHub repository gogs/gogs prior to 0.12.5.

### CVE-2022-0415

Remote Command Execution in uploading repository file in GitHub repository gogs/gogs prior to 0.12.6.

### CVE-2022-0870

Server-Side Request Forgery (SSRF) in GitHub repository gogs/gogs prior to 0.12.5.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @kalbasit
Cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166647
