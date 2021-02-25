From: "eviefp" <eviefp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc8.10.x: update cabal-install version to 3.4.0.0
Date: Thu, 25 Feb 2021 11:20:19 +0000
Message-ID: <114344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114344
X-GitHub-Login: eviefp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure if this is the correct solution, but `cabal-install` fails on pretty much all GHC 8.10.x since its update. Is this the correct way to fix the problem?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114344
base-commit: 75da00cacdb25ca035ccf9a4b53a858d9d809207
