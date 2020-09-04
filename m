From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildSupport.rust: fix typo in verifyCargoDeps message
Date: Fri, 04 Sep 2020 00:09:15 +0000
Message-ID: <97058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97058
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a minor typo within the `verifyCargoDeps` message:

"Build the derivation and wait **_for_** it to fail with a hash mismatch"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97058
base-commit: a58cda7b77d815f0de90d21d5a2501b52fcfad4d
