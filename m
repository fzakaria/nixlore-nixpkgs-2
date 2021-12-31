From: "Max Niederman" <max@maxniederman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add .vscode/
Date: Fri, 31 Dec 2021 20:31:46 +0000
Message-ID: <152994.patch.ec3a993710d7@nixpkgs.nixlore.dev>
In-Reply-To: <152994@nixpkgs.nixlore.dev>
References: <152994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152994/commits/ec3a993710d73c27cf7cf4a45fe69ff1c4d834ef
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 85b94d882521..1411ef7e1c7c 100644
--- a/.gitignore
+++ b/.gitignore
@@ -3,6 +3,7 @@
 .*.swp
 .*.swo
 .idea/
+.vscode/
 outputs/
 result
 result-*
