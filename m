From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: add patch improving 9p performance
Date: Thu, 13 Oct 2022 16:27:10 +0000
Message-ID: <195830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195830
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes
This patch has been accepted by the upstream 9p subsystem maintainer and should improve the performance of NixOS tests massively.

###### Things done

- [x] Built NixOS tests for nextcloud
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195830
base-commit: d0c935df26d69847ddca8f5feda9752a6ae29e52
