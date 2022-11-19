From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jetbrains.idea-ultimate: Update download link
Date: Sat, 19 Nov 2022 16:23:44 +0000
Message-ID: <201931.patch.52ac262ebd70@nixpkgs.nixlore.dev>
In-Reply-To: <201931@nixpkgs.nixlore.dev>
References: <201931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201931/commits/52ac262ebd702efe00031e5ce84f2f5d63c5b2d0
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/versions.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 193f8c3daecf..5f2c93242466 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -42,10 +42,10 @@
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
-      "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-no-jbr.tar.gz",
+      "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
       "version": "2022.3.1",
       "sha256": "ce807ba3a776e14f85dbd38f2744fc97e54318561eddd1c265f0d2cacc2565da",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.1-no-jbr.tar.gz",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.1.tar.gz",
       "build_number": "223.8214.52"
     },
     "mps": {
