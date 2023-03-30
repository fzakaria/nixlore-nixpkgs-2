From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dapr-cli: 1.8.1 -> 1.10.0
Date: Thu, 30 Mar 2023 17:21:33 +0000
Message-ID: <223934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223934
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Upgrade.

`subPackages` is now required because `/tests` now contain `package main`s.

/cc @lucperkins

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223934
base-commit: 0bf4fbe52d61c77d27239dafc7e549d419bb0790
