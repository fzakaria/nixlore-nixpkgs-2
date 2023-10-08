From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add _0b11stan
Date: Sun, 08 Oct 2023 15:51:16 +0000
Message-ID: <259785.patch.78a83b6645c7@nixpkgs.nixlore.dev>
In-Reply-To: <259785@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785/commits/78a83b6645c7edbd30c72cd6334dd61f7d563053
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e235b30d7a3b..b4ff034ae381 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -58,6 +58,12 @@
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
+  _0b11stan = {
+    name = "Tristan Auvinet Pinaudeau";
+    email = "tristan@tic.sh";
+    github = "0b11stan";
+    githubId = 27831931;
+  };
   _0qq = {
     email = "0qqw0qqw@gmail.com";
     github = "0qq";
