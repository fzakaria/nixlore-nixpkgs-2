From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cozy-drive: init. remove unwanted rl section
Date: Sat, 05 Mar 2022 10:19:29 +0000
Message-ID: <162870.patch.1a0b561c2148@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/1a0b561c2148e3d4a6cc2db3d4034ce5581f4d27
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 7766317f0411..f314272a18dd 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -847,12 +847,6 @@ Superuser created successfully.
           2020 to 2021
         </para>
       </listitem>
-      <listitem>
-        <para>
-          The <literal>cozy-drive</literal> package has been added.
-          v3.29.0.
-        </para>
-      </listitem>
       <listitem>
         <para>
           the <literal>mingw-64</literal> package has been upgraded from
