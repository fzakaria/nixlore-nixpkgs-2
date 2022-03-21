From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "openai: add python3Packages.wandb dependency"
Date: Mon, 21 Mar 2022 19:00:09 +0000
Message-ID: <165150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#161725

Breaks package for darwin users.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165150
base-commit: 9d237afebb9363882a30505ed81bbbb8a7090cf6
