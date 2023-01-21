From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/manpage-urls.json: add mpd
Date: Sat, 21 Jan 2023 11:41:21 +0000
Message-ID: <211911.patch.571800c4ee72@nixpkgs.nixlore.dev>
In-Reply-To: <211911@nixpkgs.nixlore.dev>
References: <211911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211911/commits/571800c4ee72d28949b4eb6e20f2156dfea28888
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manpage-urls.json | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
index 0ff4b762bec7..396059d5a114 100644
--- a/doc/manpage-urls.json
+++ b/doc/manpage-urls.json
@@ -1,5 +1,7 @@
 {
-  "nix.conf(5)": "https://nixos.org/manual/nix/stable/#sec-conf-file",
+  "mpd(1)": "https://mpd.readthedocs.io/en/latest/mpd.1.html",
+  "mpd.conf(5)": "https://mpd.readthedocs.io/en/latest/mpd.conf.5.html",
+  "nix.conf(5)": "https://nixos.org/manual/nix/stable/command-ref/conf-file.html",
 
   "journald.conf(5)": "https://www.freedesktop.org/software/systemd/man/journald.conf.html",
   "logind.conf(5)": "https://www.freedesktop.org/software/systemd/man/logind.conf.html",
