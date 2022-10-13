From: "Mark K Gardner" <22477669+mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Updates rl-2211.section.xml
Date: Thu, 13 Oct 2022 14:51:37 +0000
Message-ID: <195818.patch.fa042df135f1@nixpkgs.nixlore.dev>
In-Reply-To: <195818@nixpkgs.nixlore.dev>
References: <195818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195818/commits/fa042df135f14c178306770a12cb730862cce894
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2211.section.xml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index b15927001901..4f598f7fa4ac 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -118,6 +118,11 @@
           would in NixOS 22.05 and earlier.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          LXD now supports creating Open vSwitch bridges.
+        </para>
+      </listitem>
       <listitem>
         <para>
           PHP now defaults to PHP 8.1, updated from 8.0.
