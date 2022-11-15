From: "adarshb20" <adarshb94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update release notes xml
Date: Tue, 15 Nov 2022 12:36:55 +0000
Message-ID: <201310.patch.1c2171e955fe@nixpkgs.nixlore.dev>
In-Reply-To: <201310@nixpkgs.nixlore.dev>
References: <201310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201310/commits/1c2171e955fe21a2e4d41469e7711191bd69d14a
X-GitHub-Login: adarshb20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2211.section.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index e9f4f707f52f..0fc6e5456651 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -1224,6 +1224,12 @@
           the npm install step prunes dev dependencies.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>arangodb</literal> package version is bumped from
+          3.5.3 to 3.9.3.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
