From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/CODEOWNERS: add terraform-providers
Date: Fri, 31 Dec 2021 07:47:05 +0000
Message-ID: <152894.patch.a676c550b990@nixpkgs.nixlore.dev>
In-Reply-To: <152894@nixpkgs.nixlore.dev>
References: <152894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152894/commits/a676c550b9901588d380a4d88585637f6651ff05
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 3e527f9529e2..b69988a92b0c 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -248,3 +248,6 @@
 /pkgs/development/compilers/nim  @ehmry
 /pkgs/development/nim-packages  @ehmry
 /pkgs/top-level/nim-packages.nix  @ehmry
+
+# terraform providers
+/pkgs/applications/networking/cluster/terraform-providers @zowoq
