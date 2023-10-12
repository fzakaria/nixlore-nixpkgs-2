From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Bump registry
Date: Thu, 12 Oct 2023 06:59:37 +0000
Message-ID: <260615.patch.ddadf5f46ac9@nixpkgs.nixlore.dev>
In-Reply-To: <260615@nixpkgs.nixlore.dev>
References: <260615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260615/commits/ddadf5f46ac96423efbd67228ffe84361743c253
X-GitHub-Login: jiaqiwang969
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/registry.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/julia-modules/registry.nix b/pkgs/development/julia-modules/registry.nix
index 1bf90ba4dc12..4edeba9cf86c 100644
--- a/pkgs/development/julia-modules/registry.nix
+++ b/pkgs/development/julia-modules/registry.nix
@@ -3,6 +3,6 @@
 fetchFromGitHub {
   owner = "CodeDownIO";
   repo = "General";
-  rev = "dc0391360dae7df192af26c9faa901cfff2674c7";
-  sha256 = "0prv4kvwxj416i599bh65bhb8pd5w9i173bzy5akx68mzs96kch1";
+  rev = "eb8b90dfc4fc777f006a51d4dc79e601ae3f71d4";
+  sha256 = "1k07w93y115v41imybxn88hbzg0krsdn58mwxwqvpa05z5sc6baz";
 }
