From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws: fix typo
Date: Tue, 07 Jun 2022 12:57:34 +0000
Message-ID: <176707.patch.9f25c265d680@nixpkgs.nixlore.dev>
In-Reply-To: <176707@nixpkgs.nixlore.dev>
References: <176707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176707/commits/9f25c265d680bfda8784125c45698010a0cb7e80
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2211.section.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 82553d5a69b4..f93f56898d13 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -511,7 +511,7 @@
       <listitem>
         <para>
           The <literal>aws</literal> package has been removed due to
-          being abandoned by the upstream. It is recmomended to use
+          being abandoned by the upstream. It is recommended to use
           <literal>awscli</literal> or <literal>awscli2</literal>
           instead.
         </para>
