From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .github/CODEOWNERS: add editorconfig
Date: Thu, 30 Jul 2020 22:38:55 +0000
Message-ID: <94265.patch.07a018ae0235@nixpkgs.nixlore.dev>
In-Reply-To: <94265@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265/commits/07a018ae0235f8ed2ffe7d523d80b35ef7757dd2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index a35e7f6a3f20..4be9ae506ea1 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -13,6 +13,9 @@
 # GitHub actions
 /.github/workflows @Mic92 @zowoq
 
+# EditorConfig
+/.editorconfig @Mic92 @zowoq
+
 # Libraries
 /lib                        @edolstra @nbp @infinisil
 /lib/systems                @nbp @ericson2314 @matthewbauer
