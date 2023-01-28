From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-22.11] nextcloud26: init at 26.0.0beta1"
Date: Sat, 28 Jan 2023 20:58:33 +0000
Message-ID: <213226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#213133

Backporting beta releases to stable is wrong and shouldn't be done especially with new packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213226
base-commit: c9704ee0baf283cb600402f129ca9759af978460
