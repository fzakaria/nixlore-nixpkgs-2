From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] pkg(cozy-drive): Add rl-2111 section ran with script
Date: Sat, 05 Mar 2022 10:19:24 +0000
Message-ID: <162870.patch.8777d26aa16a@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/8777d26aa16a7354e2858e285708b3930402f306
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index f314272a18dd..7766317f0411 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -847,6 +847,12 @@ Superuser created successfully.
           2020 to 2021
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>cozy-drive</literal> package has been added.
+          v3.29.0.
+        </para>
+      </listitem>
       <listitem>
         <para>
           the <literal>mingw-64</literal> package has been upgraded from
