From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] testers.testGraphical: add
Date: Mon, 24 Jan 2022 21:38:14 +0000
Message-ID: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allows package maintainers to really quickly add basic tests that graphical programs that don't have/need a full NixOS test to verify that the package runs and gets to whatever its "intro screen" is. A few basic examples are provided.

Currently still a bit rough around the edges, gonna wait at least for #119942 to merge before undrafting this.

###### TODO

- [ ] Documentation
- [x] Rework with #119942 merged

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156613
base-commit: 746eb1d341025bde0e7ac87e5a9e8e6acf855cb8
