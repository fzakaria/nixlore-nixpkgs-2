From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] remove trailing white space
Date: Wed, 08 Feb 2023 01:38:36 +0000
Message-ID: <215228.patch.64817a5c19a4@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/64817a5c19a43ce6c29d1614f5787d4a025861fb
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/HPI/default.nix       | 2 +-
 pkgs/development/python-modules/promnesia/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/HPI/default.nix b/pkgs/development/python-modules/HPI/default.nix
index 8cb808656fca..cb25c79f480b 100644
--- a/pkgs/development/python-modules/HPI/default.nix
+++ b/pkgs/development/python-modules/HPI/default.nix
@@ -5,7 +5,7 @@
 , click
 , decorator
 , logzero
-, lxml 
+, lxml
 , more-itertools
 , mypy
 , orjson
diff --git a/pkgs/development/python-modules/promnesia/default.nix b/pkgs/development/python-modules/promnesia/default.nix
index ccbbdf07f7b4..5145bb7ad3cb 100644
--- a/pkgs/development/python-modules/promnesia/default.nix
+++ b/pkgs/development/python-modules/promnesia/default.nix
@@ -4,7 +4,7 @@
 , beautifulsoup4
 , cachew
 , fastapi
-, HPI 
+, HPI
 , httptools
 , logzero
 , lxml
@@ -12,14 +12,14 @@
 , more-itertools
 , mypy
 , orgparse
-, pytz 
+, pytz
 , setuptools
 , setuptools-scm
 , sqlcipher3
 , tzlocal
 , urlextract
 , uvicorn
-, uvloop 
+, uvloop
 , watchfiles
 , websockets
 }:
