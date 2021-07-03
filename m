From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QMK shell.nix enviroment
Date: Sat, 03 Jul 2021 03:15:34 +0000
Message-ID: <129065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

QMK is already packaged into Nixpkgs (https://github.com/NixOS/nixpkgs/pull/127863). However, it does not work standalone - it is a tool made to manipulate QMK firmware source tree.

Therefore, its best use case is inside a well-crafted `shell.nix` file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129065
