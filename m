From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] haskellPackages: update list of broken packages
Date: Sat, 06 Aug 2022 12:07:47 +0000
Message-ID: <185409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185409
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out we can shrink the list of broken packages quite a bit as upstream projects adapt to GHC 9.0, aeson 2.0 etc.

Follow-up to #184194.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185409
base-commit: 484d681ddd65aa615a84036ded0324c6ef2a9168
