From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2023.1 -> 2023.1.3
Date: Tue, 20 Jun 2023 21:10:01 +0000
Message-ID: <238827.patch.c1f146de50fe@nixpkgs.nixlore.dev>
In-Reply-To: <238827@nixpkgs.nixlore.dev>
References: <238827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238827/commits/c1f146de50feadf50f0bc759c4adbc18e1cf5dd6
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 72 +++++++++----------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 8e780061a9c5..80f80f3d0443 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -19,10 +19,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "12856b7571ff789a427361cfcb4cb1743e7f3af77f611ceda57aafe847328865",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1.tar.gz",
-      "build_number": "231.8109.197"
+      "version": "2023.1.2",
+      "sha256": "5d53853577b2679cccdd6a409d239a4bc0c1b5c612234b40dbab78d9e3d2a446",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2.tar.gz",
+      "build_number": "231.9011.36"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,18 +43,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "f222f0282bebe2e8c3fef6a27b160c760c118e45a0cdb7c9053d645a8e00844a",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.2.tar.gz",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "336ec81b78645349e0b476047e2d1993ed3f1c571f8961565a3e47fe5c9c02bf",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.3.tar.gz",
+      "build_number": "231.9161.38"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "e1a26070e91bdc6a7d262aeda316a72908d1ffbb8b500f086665bfcd29de249a",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.2.tar.gz",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "a58954ed6732eb799502e14b250ead8b21e00c3f064e196ada34dcd6a3a3f399",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.3.tar.gz",
+      "build_number": "231.9161.38"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -134,10 +134,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "dc118f466b6e5fa3e6c449f25977d5d1fc6746c004a000464802c535a1bdaa90",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1.dmg",
-      "build_number": "231.8109.197"
+      "version": "2023.1.2",
+      "sha256": "5f4375f653ce28b45e17c972ca71b8b34866e76e9a324a6cc3bd482ad4421b04",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2.dmg",
+      "build_number": "231.9011.36"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -158,18 +158,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "d313f3308788e2a6646c67c4c00afbf4dd848889009de32b93e1ef8bf80a529b",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.2.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "a7a71c941df436b8b5e78b679f1810cb9395663a788a114c1bbaeb99054e0ccf",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.3.dmg",
+      "build_number": "231.9161.38"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "7242ff72b56a0337f0bbc20b0dea4675759e1228f86bcb1c0dab3311f9f8d709",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.2.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "d460609c97d970a9cbbe753067bb7d829ef2d124a6494ae1e4aa3b4ec44191f6",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.3.dmg",
+      "build_number": "231.9161.38"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -249,10 +249,10 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "7b5b4388303bf7d381597995e3f4d5684c0f60a4e5ad5a4481ab4e451be6e2cf",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1-aarch64.dmg",
-      "build_number": "231.8109.197"
+      "version": "2023.1.2",
+      "sha256": "f9ef32141d044c371de6f410f8d53f8b45bc7339aea45c29bfc345d1c54d9198",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2-aarch64.dmg",
+      "build_number": "231.9011.36"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -273,18 +273,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "f269422723105de9c28c61c95f7c74cc4481032abaf980ace7e4fd2d7f00dca5",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "c815f1f1af1e4c781b4cb8fda629e83b40e12b6f18485a2bf3a5cfce8a9a78dc",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.38"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "d8ae93ade97ddd30c91fd2a828763b1c952e8c206f04fbdb9d79ea2207955a8e",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "7b9d9d69378d6fb256bede3e6feac39a0f3b0600c25f5a891c6ade73f7273b72",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.38"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
