From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Add vcpkg
Date: Fri, 17 Dec 2021 15:30:33 +0000
Message-ID: <151096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151096
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

vcpkg is a package manager for C++ and many large and very small libraries are packaged there. Many of my projects use it for CMake configuration and for its toolchain file that automatically download and build libraries.

I want to setup dev environment with nix and this is one of the packages I'm looking for that I've been building manually (since the brew packaged vcpkg is not well configured for manifest files support)

**Metadata**

* homepage URL: https://vcpkg.io/
* source URL: https://github.com/microsoft/vcpkg
* license: MIT
* platforms: unix, linux, darwin, windows

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151096
