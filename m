From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bintray/JCenter are going offline on 1st of May
Date: Thu, 04 Feb 2021 11:01:19 +0000
Message-ID: <111896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111896
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source: https://jfrog.com/blog/into-the-sunset-bintray-jcenter-gocenter-and-chartcenter/

Affected packages:

- [x] ~`pkgs/tools/typesetting/asciidoctorj/default.nix` @moaxcp~
- [x] `pkgs/applications/editors/eclipse/plugins.nix` @romildo
- [x] ~`pkgs/applications/graphics/ipe/default.nix`~
- [x] ~`pkgs/development/libraries/libnfc/default.nix`~
- [x] ~`pkgs/development/compilers/jetbrains-jdk/default.nix`~
- [x] ~`pkgs/development/tools/jbake/default.nix`~
- [x] ~`pkgs/development/interpreters/groovy/default.nix`~


Boost packaging is also affected, but luckily there are two mirror locations for the sources (sourceforge and bintray)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111896
