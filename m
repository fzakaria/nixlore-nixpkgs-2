From: "Dmitriy" <43755002+psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add .envrc
Date: Wed, 02 Mar 2022 07:42:41 +0000
Message-ID: <162462.patch.a9c74743144c@nixpkgs.nixlore.dev>
In-Reply-To: <162462@nixpkgs.nixlore.dev>
References: <162462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162462/commits/a9c74743144c27cb7a25b0a6a49705a90d2b3c3b
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 1411ef7e1c7c..79458dce73e3 100644
--- a/.gitignore
+++ b/.gitignore
@@ -2,6 +2,7 @@
 ,*
 .*.swp
 .*.swo
+.envrc
 .idea/
 .vscode/
 outputs/
