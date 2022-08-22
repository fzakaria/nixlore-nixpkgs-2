From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/CODEOWNERS: remove rust docs/packaging
Date: Mon, 22 Aug 2022 22:05:07 +0000
Message-ID: <187925.patch.800e6594fecc@nixpkgs.nixlore.dev>
In-Reply-To: <187925@nixpkgs.nixlore.dev>
References: <187925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187925/commits/800e6594feccbd2fa011c57ff215ec4cf975dd4e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 659433b4e6b5..264305299f1b 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -122,8 +122,6 @@
 
 # Rust
 /pkgs/development/compilers/rust @Mic92 @LnL7 @zowoq
-/pkgs/build-support/rust @zowoq
-/doc/languages-frameworks/rust.section.md @zowoq
 
 # C compilers
 /pkgs/development/compilers/gcc @matthewbauer
