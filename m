From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: suricata-6.0.2: 1 advisory [9.8]
Date: Mon, 29 Nov 2021 17:39:29 +0000
Message-ID: <147905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147905
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=suricata&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=suricata+in%3Apath&type=Code)

* [ ] [CVE-2021-37592](https://nvd.nist.gov/vuln/detail/CVE-2021-37592) CVSSv3=9.8 (nixos-21.05)

## CVE details

### CVE-2021-37592

Suricata before 5.0.8 and 6.x before 6.0.4 allows TCP evasion via a client with a crafted TCP/IP stack that can send a certain sequence of segments.

-----
Scanned versions: nixos-21.05: 4f37689c8a2.

Cc @magenbluten

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147905
