From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electron_source.electron_27: 27.0.0-beta.8 -> 27.0.0-beta.9
Date: Fri, 06 Oct 2023 20:40:13 +0000
Message-ID: <259457.patch.6d3836f80a76@nixpkgs.nixlore.dev>
In-Reply-To: <259457@nixpkgs.nixlore.dev>
References: <259457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259457/commits/6d3836f80a760b4598b320a3852059aeca6e7e76
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 021f0ee2427d..328a03aaa401 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3,10 +3,10 @@
         "deps": {
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-oLzqasdnnsAizie6fl56bWs1m+IzWn5/7mGimUVYrQU=",
+                "hash": "sha256-tQzmHL107F2jO6oDhkSDSOM+q91wxfYvrM9dw7jNlRE=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v27.0.0-beta.8"
+                "rev": "v27.0.0-beta.9"
             },
             "src": {
                 "fetcher": "fetchFromGitiles",
@@ -873,7 +873,7 @@
                 "rev": "78d3966b3c331292ea29ec38661b25df0a245948"
             }
         },
-        "version": "27.0.0-beta.8",
+        "version": "27.0.0-beta.9",
         "modules": "118",
         "chrome": "118.0.5993.18",
         "node": "18.17.1",
