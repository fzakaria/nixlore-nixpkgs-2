From: "Lele Gaifax" <lele@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/languages-frameworks/python: add missing back quote
Date: Mon, 12 Jun 2023 14:17:02 +0000
Message-ID: <237361.patch.6c824525a2bb@nixpkgs.nixlore.dev>
In-Reply-To: <237361@nixpkgs.nixlore.dev>
References: <237361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237361/commits/6c824525a2bb3aa567d3baaab01fc5d416c8f039
X-GitHub-Login: lelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 10f5e3938ce4..d9a13aef6e60 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -995,7 +995,7 @@ and in this case the `python3` interpreter is automatically used.
 ### Interpreters {#interpreters}
 
 Versions 2.7, 3.8, 3.9, 3.10 and 3.11 of the CPython interpreter are available
-as respectively `python27`, python38`, `python39`, `python310` and `python311`.
+as respectively `python27`, `python38`, `python39`, `python310` and `python311`.
 The aliases `python2` and `python3` correspond to respectively `python27` and
 `python310`. The attribute `python` maps to `python2`. The PyPy interpreters
 compatible with Python 2.7 and 3 are available as `pypy27` and `pypy3`, with
