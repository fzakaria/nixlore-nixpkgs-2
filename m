From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zathura: move texlive to nativeBuildInputs
Date: Wed, 05 Apr 2023 23:12:20 +0000
Message-ID: <224902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Texlive is used at build-time, not run-time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224902
base-commit: 5ea854454e5af22f661ffe7b661eac584f4ecd76
