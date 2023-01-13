From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add qbit to go maintainers
Date: Fri, 13 Jan 2023 13:07:58 +0000
Message-ID: <210528.patch.0377e94de097@nixpkgs.nixlore.dev>
In-Reply-To: <210528@nixpkgs.nixlore.dev>
References: <210528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210528/commits/0377e94de0971bcc8ba840cf4b9e79745f5dcb23
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index b37d2d0a28a0..8bf5f07bc4e7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -280,6 +280,7 @@ with lib.maintainers; {
       kalbasit
       mic92
       zowoq
+      qbit
     ];
     scope = "Maintain Golang compilers.";
     shortName = "Go";
