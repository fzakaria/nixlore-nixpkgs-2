From: "aryeh-looker" <aryeh-looker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake 2.8.12
Date: Tue, 04 Oct 2022 23:01:35 +0000
Message-ID: <194513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194513
X-GitHub-Login: aryeh-looker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
CMake is an open-source, cross-platform family of tools designed to build, test and package software. CMake is used to control the software compilation process using simple platform and compiler independent configuration files, and generate native makefiles and workspaces that can be used in the compiler environment of your choice. The suite of CMake tools were created by Kitware in response to the need for a powerful, cross-platform build environment for open-source projects such as ITK and VTK.

**More info**
Support for cmake 2.8.12 and lower is being deprecated; thus having an older release available would allow for compilation of older packages
```
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 2.8.12 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.
```
**Metadata**

* homepage URL: https://cmake.org/
* source URL: https://cmake.org/download/
* license: BSD 3-clause
* platforms: linux amd64/x86_64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194513
