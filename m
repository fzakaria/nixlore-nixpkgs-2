From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazel: add README file to point to the maintainers team.
Date: Mon, 13 Dec 2021 12:57:07 +0000
Message-ID: <150529.patch.7f4d15363705@nixpkgs.nixlore.dev>
In-Reply-To: <150529@nixpkgs.nixlore.dev>
References: <150529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150529/commits/7f4d15363705a8047058a4b32c9151ba0ad0d476
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/README.md | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/bazel/README.md

diff --git a/pkgs/development/tools/build-managers/bazel/README.md b/pkgs/development/tools/build-managers/bazel/README.md
new file mode 100644
index 000000000000..69ec0e30e157
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bazel/README.md
@@ -0,0 +1,7 @@
+# The Bazel build tool
+
+https://bazel.build/
+
+The bazel tool requires regular maintenance, especially under darwin, so we created a maintainers team.
+
+Please ping @NixOS/bazel in your github PR/issue to increase your chance of a quick turnaround, thanks!
