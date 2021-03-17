From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM 12
Date: Wed, 17 Mar 2021 14:12:01 +0000
Message-ID: <116629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116629
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 12 (not yet released, currently at RC3) will be required for building Chromium M90+ (currently in the beta channel; stable release planned for 2021-04-13; s. 5e42fea124a2882cd6ac5e27c9827bdf97c29282).
cc @ggreif: I couldn't find a draft PR for LLVM 12 yet. Are you already working on it or currently busy?

LLVM Release Schedule:
- 12.0.0:
  - Jan 26: release/12.x branch, 12.0.0-rc1
  - Feb 23: 12.0.0-rc2
  - Mar 2: 12.0.0-final

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116629
