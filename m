From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.{xpadneo, xone}: fix after simplifying sourceRoot
Date: Sat, 26 Aug 2023 14:36:05 +0000
Message-ID: <251610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251610
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commits 68be474e30887a66e0530edfc898b74fb5dd5d26 and 5a0f953d9ffe5c40df263ccccffa647a86729f5a.

@vcunat pointed out the above commits broke them in https://github.com/NixOS/nixpkgs/commit/5a0f953d9ffe5c40df263ccccffa647a86729f5a#commitcomment-125587480.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251610
base-commit: 4cdbb53d13d08b544a7928e55c1c76308e3ca3f1
