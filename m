From: "olimorris" <olimorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add VLS language server as a node package
Date: Sat, 24 Apr 2021 08:09:44 +0000
Message-ID: <120498.patch.525c0852ca1d@nixpkgs.nixlore.dev>
In-Reply-To: <120498@nixpkgs.nixlore.dev>
References: <120498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120498/commits/525c0852ca1de0c17a09c60aaa2464ba18d58b85
X-GitHub-Login: olimorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 3708 +++++++++--------
 2 files changed, 1966 insertions(+), 1743 deletions(-)

[nixlore: this patch is 339729 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/525c0852ca1de0c17a09c60aaa2464ba18d58b85.patch
