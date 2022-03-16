From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] berglas: 0.5.1 -> 0.6.2
Date: Wed, 16 Mar 2022 17:42:28 +0000
Message-ID: <164463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164463
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

berglas: 0.5.1 -> 0.6.2

* Tests enabled. Failing tests are skipped.

Note: Test list to disable was long. So I abstracted it somewhat. Either way it is not pretty. Bash is too painful (lacks better map/nested data structures) so I used Nix. At least, it is working at it is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164463
base-commit: ae772b075c63434fdeb3abd3f7187a5604a66987
