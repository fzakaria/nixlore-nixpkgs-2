From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add myself to maintainers
Date: Tue, 09 Aug 2022 21:07:56 +0000
Message-ID: <185840.patch.d69cdc038953@nixpkgs.nixlore.dev>
In-Reply-To: <185840@nixpkgs.nixlore.dev>
References: <185840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185840/commits/d69cdc038953c91631a2b58b2f02b0b169e601d9
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea6c70d8c6db..eec282cfc90b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9796,6 +9796,12 @@
     githubId = 25278;
     name = "Otavio Salvador";
   };
+  otini = {
+    name = "Olivier Nicole";
+    email = "olivier@chnik.fr";
+    github = "OlivierNicole";
+    githubId = 14031333;
+  };
   otwieracz = {
     email = "slawek@otwiera.cz";
     github = "otwieracz";
