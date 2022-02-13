From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .editorconfig: remove enpass
Date: Sun, 13 Feb 2022 19:41:23 +0000
Message-ID: <159885.patch.2e695bd0a6c2@nixpkgs.nixlore.dev>
In-Reply-To: <159885@nixpkgs.nixlore.dev>
References: <159885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159885/commits/2e695bd0a6c251a97a0a58f3b4a9b93d56e6584d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 532bb4824340..72fb3f8967c2 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -81,9 +81,6 @@ trim_trailing_whitespace = unset
 [pkgs/tools/misc/timidity/timidity.cfg]
 trim_trailing_whitespace = unset
 
-[pkgs/tools/security/enpass/data.json]
-insert_final_newline = unset
-trim_trailing_whitespace = unset
 
 [pkgs/top-level/emscripten-packages.nix]
 trim_trailing_whitespace = unset
