From: "Lennart" <lennart@lnrt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add riotbib as maintainer
Date: Fri, 29 Oct 2021 15:18:40 +0000
Message-ID: <143679.patch.e832498761c8@nixpkgs.nixlore.dev>
In-Reply-To: <143679@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679/commits/e832498761c888dba37a8442c4458ec4db554d80
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e3a5f97f432..fdcadf969778 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9613,6 +9613,12 @@
     githubId = 37246692;
     name = "Riley Inman";
   };
+  riotbib = {
+    email = "github-nix@lnrt.de";
+    github = "riotbib";
+    githubId = 43172581;
+    name = "Lennart Mühlenmeier";
+  };
   ris = {
     email = "code@humanleg.org.uk";
     github = "risicle";
