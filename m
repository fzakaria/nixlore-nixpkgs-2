From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Fix table rendering. Add the target of the link to the X1 profile
Date: Sat, 20 Jun 2020 11:12:13 +0000
Message-ID: <91160.patch.b9bdfee8c3a6@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b9bdfee8c3a6ff02b3b211892cfba7e60a7f9943
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/README.md b/README.md
index b5fcb93ef274..b2742d0c5719 100644
--- a/README.md
+++ b/README.md
@@ -55,6 +55,7 @@ imports = [
 [Apple MacBook Pro 10,1]: apple/macbook-pro/10-1
 [Dell XPS 15 9550]: dell/xps/15-9550
 [Inverse Path USB armory]: inversepath/usbarmory
+[Lenovo ThinkPad X1 gen6]: lenovo/thinkpad/x1/6th-gen
 [Microsoft Surface Pro 3]: microsoft/surface-pro/3
 [Raspberry Pi 2]: raspberry-pi/2
 [Samsung Series 9 NP900X3C]: samsung/np900x3c
