From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.tdlib: unbreak
Date: Sun, 19 Feb 2023 05:31:03 +0000
Message-ID: <217091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217091
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreak tdlib and its dependencies by same upstream (tdlib-types, tdlib-gen, language-tl). Builds succesfully on x64_64, but I see no reason for it to not build elsewhere.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217091
base-commit: 2534cd7dad20997989f20b6e1bafc99d5fe53642
