From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud-apps.json: adds memories
Date: Mon, 17 Jul 2023 22:11:09 +0000
Message-ID: <244066.patch.e44e079e806e@nixpkgs.nixlore.dev>
In-Reply-To: <244066@nixpkgs.nixlore.dev>
References: <244066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244066/commits/e44e079e806e49a42a82726982fbcdff63b9ba1d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an app that improves handling of photos in nextcloud with albums for instance
---
 pkgs/servers/nextcloud/packages/nextcloud-apps.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 022a4f14f2eb..26b57eba0603 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -12,6 +12,7 @@
 , "keeweb"
 , "mail"
 , "maps"
+, "memories"
 , "news"
 , "notes"
 , "notify_push"
