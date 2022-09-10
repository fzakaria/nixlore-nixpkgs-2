From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fusuma: 1.3.0 -> 2.4.1 (Gemfile)
Date: Sat, 10 Sep 2022 16:06:56 +0000
Message-ID: <190696.patch.cbd109d9deab@nixpkgs.nixlore.dev>
In-Reply-To: <190696@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696/commits/cbd109d9deabf8f0cc4ce762232f90c2e869dc85
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fusuma/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
index 9aa2c3ac71a8..7bb1d574fd69 100644
--- a/pkgs/tools/inputmethods/fusuma/Gemfile
+++ b/pkgs/tools/inputmethods/fusuma/Gemfile
@@ -1,2 +1,2 @@
 source 'https://rubygems.org'
-gem "fusuma"
+gem 'fusuma', '2.4.1'
