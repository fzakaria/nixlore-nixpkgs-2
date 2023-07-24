From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/42] CODEOWNERS: Add myself to the newly added files
Date: Mon, 24 Jul 2023 21:20:30 +0000
Message-ID: <245243.patch.b0f61e3da26a@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/b0f61e3da26a3bda576852817f1f62fb6894f077
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 45bc58a9def7..303c09abb20a 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -63,6 +63,15 @@
 /.github/PULL_REQUEST_TEMPLATE.md @infinisil
 /doc/contributing/ @fricklerhandwerk @infinisil
 /doc/contributing/contributing-to-documentation.chapter.md @jtojnar @fricklerhandwerk @infinisil
+/lib/README.md @infinisil
+/doc/README.md @infinisil
+/nixos/README.md @infinisil
+/pkgs/README.md @infinisil
+/maintainers/README.md @infinisil
+
+# User-facing development documentation
+/doc/development.md @infinisil
+/doc/development @infinisil
 
 # NixOS Internals
 /nixos/default.nix                                    @infinisil
