From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos/doc: Fix release notes syntax
Date: Sat, 20 Mar 2021 09:18:05 +0000
Message-ID: <117015.patch.b19f08ec61c7@nixpkgs.nixlore.dev>
In-Reply-To: <117015@nixpkgs.nixlore.dev>
References: <117015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117015/commits/b19f08ec61c731c18cd12090af9bed24111362e8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2105.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
index 39b441a0049b..8a6343123b1e 100644
--- a/nixos/doc/manual/release-notes/rl-2105.xml
+++ b/nixos/doc/manual/release-notes/rl-2105.xml
@@ -58,10 +58,10 @@
     </para>
    </listitem>
    <listitem>
-    </para>
-    Python optimizations were disabled again. Builds with optimizations enabled
-    are not reproducible. Optimizations can now be enabled with an option.
     <para>
+     Python optimizations were disabled again. Builds with optimizations enabled
+     are not reproducible. Optimizations can now be enabled with an option.
+    </para>
    </listitem>
   </itemizedlist>
  </section>
