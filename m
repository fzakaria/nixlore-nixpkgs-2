From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove trailing white space to satisfy EditorConfig test
Date: Thu, 22 Oct 2020 21:46:52 +0000
Message-ID: <101417.patch.610b47f66654@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417/commits/610b47f66654033a882a7105933ec16ec8c63931
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
index 3ab93616d90e..23e4782ef6ed 100644
--- a/doc/stdenv/meta.xml
+++ b/doc/stdenv/meta.xml
@@ -295,8 +295,8 @@ meta.hydraPlatforms = [];
     </term>
     <listitem>
      <para>
-      This optional entry can be used to refer (with a URL) to a thumbnail sized screenshot of the package's application. A good source of 
-      appropriate screenshots is the website <link
+      This optional entry can be used to refer (with a URL) to a thumbnail sized screenshot of the package's application.
+      A good source of appropriate screenshots is the website <link
           xlink:href="https://screenshots.debian.net/"> <filename>https://screenshots.debian.net/</filename></link>. The suggested size of a thumbnail image is 160x120 pixels or less.
      </para>
     </listitem>
@@ -307,8 +307,8 @@ meta.hydraPlatforms = [];
     </term>
     <listitem>
      <para>
-      This optional entry can be used to refer (with a URL) to a screenshot of the package's application. A good source of 
-      appropriate screenshots is the website <link
+      This optional entry can be used to refer (with a URL) to a screenshot of the package's application.
+      A good source of appropriate screenshots is the website <link
           xlink:href="https://screenshots.debian.net/"> <filename>https://screenshots.debian.net/</filename></link>. The suggested size of an image is 800x600 pixels or less.
        An example is provided in the pingus package:
        <programlisting>
