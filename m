From: "z0al" <z0al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 19 Sep 2022 23:29:57 +0000
Message-ID: <191981.patch.02aa8be7574e@nixpkgs.nixlore.dev>
In-Reply-To: <191981@nixpkgs.nixlore.dev>
References: <191981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191981/commits/02aa8be7574e049a3e3f115089c9941c9bf50d32
X-GitHub-Login: z0al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json | 590 +++++++++++++++++-
 .../desktops/gnome/extensions/extensions.json | 386 +++++++-----
 2 files changed, 820 insertions(+), 156 deletions(-)

[nixlore: this patch is 2597820 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/02aa8be7574e049a3e3f115089c9941c9bf50d32.patch
