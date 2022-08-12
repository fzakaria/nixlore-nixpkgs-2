From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drop commit text
Date: Fri, 12 Aug 2022 02:54:20 +0000
Message-ID: <186221.patch.0b41ccd560f5@nixpkgs.nixlore.dev>
In-Reply-To: <186221@nixpkgs.nixlore.dev>
References: <186221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186221/commits/0b41ccd560f504db948d9d45647ce7e0936e5bcc
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/paths.patch | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
index c5e8776e11d3..7114dc4eca15 100644
--- a/pkgs/applications/networking/msmtp/paths.patch
+++ b/pkgs/applications/networking/msmtp/paths.patch
@@ -1,9 +1,4 @@
-commit 35cab741af069571cf4c55e0ce1ae96617d5778c
-Author: Peter Hoeg <peter@hoeg.com>
-Date:   Fri Aug 12 10:52:22 2022 +0800
-
-    nixify
-
+35cab741af069571cf4c55e0ce1ae96617d5778c nixify
 diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
 index d8b4039..1ab89f8 100755
 --- a/scripts/msmtpq/msmtpq
