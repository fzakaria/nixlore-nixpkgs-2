From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] elpa-packages: updated 2023-06-11 (from overlay)
Date: Sat, 10 Jun 2023 22:52:31 +0000
Message-ID: <237125.patch.ddb7b2f97213@nixpkgs.nixlore.dev>
In-Reply-To: <237125@nixpkgs.nixlore.dev>
References: <237125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237125/commits/ddb7b2f972139888697701a55815698800eda6ba
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/elpa-generated.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index 56ccb0333743..4459b451f8a6 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -5397,10 +5397,10 @@
       elpaBuild {
         pname = "triples";
         ename = "triples";
-        version = "0.2.7";
+        version = "0.3";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/triples-0.2.7.tar";
-          sha256 = "1p980liprsnir4wqvf0ixzykv61iaaprkc6wc0vi7a4q2pj7ra6f";
+          url = "https://elpa.gnu.org/packages/triples-0.3.tar";
+          sha256 = "0qzyhsv50qpnys28vksdv404fq6jkdd1733c21lsz15g04kaj9nf";
         };
         packageRequires = [ emacs seq ];
         meta = {
