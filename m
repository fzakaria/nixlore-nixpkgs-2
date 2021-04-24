From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Sat, 24 Apr 2021 17:09:31 +0000
Message-ID: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

<del>Heavily WIP.</del> Split out from #82131 as I'll make that one just about FreeBSD.

###### Things done

- [x] Update all versions and hashes
- [x] Everything that cross-compiled for NetBSD before the update still does
- [x] Static binaries run on NetBSD
- [x] Everything used on Darwin still works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120549
base-commit: 77b148ddd7b487aba2fbfa53e2018b288aac3124
