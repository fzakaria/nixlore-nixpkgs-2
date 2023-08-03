From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixpkgs manual, doc Python: update header in interpreters' table
Date: Thu, 03 Aug 2023 12:37:34 +0000
Message-ID: <246956.patch.2568fc320561@nixpkgs.nixlore.dev>
In-Reply-To: <246956@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956/commits/2568fc320561e8de5f210bdbe64163fc341738a5
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 016b8c410e50..59508081ea3d 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -997,8 +997,8 @@ and in this case the `python3` interpreter is automatically used.
 
 ### Interpreters {#interpreters}
 
-| Packages   | Aliases         | Interpreters |
-|------------|-----------------|------------|
+| Package    | Aliases         | Interpreter |
+|------------|-----------------|-------------|
 | python27   | python2, python | CPython 2.7 |
 | python38   | ` `             | CPython 3.8 |
 | python39   | ` `             | CPython 3.9 |
