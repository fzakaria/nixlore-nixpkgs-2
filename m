From: "Wil Taylor" <cert@wiltaylor.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update doc/languages-frameworks/qt.section.md
Date: Thu, 26 Nov 2020 09:41:44 +0000
Message-ID: <105004.patch.272d841bd1e1@nixpkgs.nixlore.dev>
In-Reply-To: <105004@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004/commits/272d841bd1e185bed2996e8373c35adc7b4a71c8
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 doc/languages-frameworks/qt.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
index 0cd7ae8b8f7b..432317e86557 100644
--- a/doc/languages-frameworks/qt.section.md
+++ b/doc/languages-frameworks/qt.section.md
@@ -1,6 +1,5 @@
+# Qt {#sec-language-qt}
 
-Qt
-=
 This section describes the differences between Nix expressions for Qt libraries and applications and Nix expressions for other C++ software. Some knowledge of the latter is assumed.
 
 There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
