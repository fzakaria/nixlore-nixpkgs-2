From: "RudraveerMandal" <RudraveerMandal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Tried to fix hspec dependency hell
Date: Sun, 26 Jun 2022 08:14:43 +0000
Message-ID: <179164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179164
X-GitHub-Login: RudraveerMandal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a dependency problem trying to install anything that requires hspec lower than version 2.8.5. I have tried to fix it but its not completely working yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179164
base-commit: 904d7aa7ed9112f9240f2b602cc0e392837b1482
