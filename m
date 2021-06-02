From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-notes: Improve 21.11 stub
Date: Wed, 02 Jun 2021 18:53:04 +0000
Message-ID: <125412.patch.bac864e44485@nixpkgs.nixlore.dev>
In-Reply-To: <125412@nixpkgs.nixlore.dev>
References: <125412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125412/commits/bac864e4448536ed37dda5cf8dcd678ff5b5c899
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml   | 17 ++++++++++++++++-
 .../doc/manual/release-notes/rl-2111.section.md |  8 +++++++-
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index dc5a30d19bc3..e861b4fe7e28 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -12,8 +12,18 @@
       </para>
     </listitem>
   </itemizedlist>
+  <section xml:id="highlights">
+    <title>Highlights</title>
+    <para>
+    </para>
+  </section>
+  <section xml:id="new-services">
+    <title>New Services</title>
+    <para>
+    </para>
+  </section>
   <section xml:id="backward-incompatibilities">
-    <title>Backward incompatibilities</title>
+    <title>Backward Incompatibilities</title>
     <itemizedlist spacing="compact">
       <listitem>
         <para>
@@ -23,4 +33,9 @@
       </listitem>
     </itemizedlist>
   </section>
+  <section xml:id="other-notable-changes">
+    <title>Other Notable Changes</title>
+    <para>
+    </para>
+  </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 6bd552c873ac..9a6da7f22bd0 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -4,6 +4,12 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 * Support is planned until the end of April 2022, handing over to 22.05.
 
-## Backward incompatibilities
+## Highlights
+
+## New Services
+
+## Backward Incompatibilities
 
 * The `staticjinja` package has been upgraded from 1.0.4 to 2.0.0
+
+## Other Notable Changes
