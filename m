From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove subversion_1_10
Date: Wed, 13 Apr 2022 01:49:20 +0000
Message-ID: <168438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While checking why we have two subversion releases I noticed that both releases are LTS versions. They receive 4 years of support and 1.10 was first released on 2018-04-13, so it's probably wise to remove it before the 22.05 release.

_Originally posted by @mweinelt in https://github.com/NixOS/nixpkgs/issues/168433#issuecomment-1097466411_

https://en.wikipedia.org/wiki/Apache_Subversion
https://subversion.apache.org/roadmap.html#release-planning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168438
