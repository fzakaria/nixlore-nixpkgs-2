From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sun, 25 Sep 2022 23:33:41 +0000
Message-ID: <192971.patch.f570f6aa98bd@nixpkgs.nixlore.dev>
In-Reply-To: <192971@nixpkgs.nixlore.dev>
References: <192971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192971/commits/f570f6aa98bdf7fef79256d9634cc5e01df5a361
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 299 ++++++++++--------
 1 file changed, 164 insertions(+), 135 deletions(-)

[nixlore: this patch is 2219203 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f570f6aa98bdf7fef79256d9634cc5e01df5a361.patch
