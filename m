From: "Zenithal (at bravo)" <hongren.zheng@tuna.tsinghua.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add zenithal
Date: Sun, 12 Sep 2021 15:37:11 +0000
Message-ID: <137541.patch.e10f7e4cc1f4@nixpkgs.nixlore.dev>
In-Reply-To: <137541@nixpkgs.nixlore.dev>
References: <137541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137541/commits/e10f7e4cc1f4678b28687cf1390a2dad55adb143
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c2ff4cec169f..9ed6f0e6f9a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12464,6 +12464,16 @@
       fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5";
     }];
   };
+  zenithal = {
+    name = "zenithal";
+    email = "i@zenithal.me";
+    github = "ZenithalHourlyRate";
+    githubId = 19512674;
+    keys = [{
+      longkeyid = "rsa4096/0x87E17EEF9B18B6C9";
+      fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9";
+    }];
+  };
   zeri = {
     name = "zeri";
     email = "68825133+zeri42@users.noreply.github.com";
