From: "Tim Fenney" <kodekata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/doc/manual/configuration/xfce.chapter.md
Date: Sat, 04 Feb 2023 21:47:27 +0000
Message-ID: <214616.patch.d1882c2a7afc@nixpkgs.nixlore.dev>
In-Reply-To: <214616@nixpkgs.nixlore.dev>
References: <214616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214616/commits/d1882c2a7afc2b568ae4765628b86d625c939306
X-GitHub-Login: timfenney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 nixos/doc/manual/configuration/xfce.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/xfce.chapter.md b/nixos/doc/manual/configuration/xfce.chapter.md
index 6a481e20320d..60771b36fa9c 100644
--- a/nixos/doc/manual/configuration/xfce.chapter.md
+++ b/nixos/doc/manual/configuration/xfce.chapter.md
@@ -54,4 +54,4 @@ run this command to do the same thing.
 $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
 ```
 
-It is necessary to logout and login again for this to take effect.
+It is necessary to log out and log in again for this to take effect.
