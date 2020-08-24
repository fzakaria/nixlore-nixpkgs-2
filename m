From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 05:24:34 +0000
Message-ID: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #84563 and #95931 

I have added inline comments in this PR to explain the changes.

Tested by building `haskell.compiler.ghcjs86` without any overrides.

cc @cdepillabout @maralorn @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96141
base-commit: 5f6fc2d8342f3c848ceafc80e7f0fcc666c128e9
