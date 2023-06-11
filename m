From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Clipboard
Date: Sun, 11 Jun 2023 14:20:25 +0000
Message-ID: <237200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237200
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Clipboard is a tool to manage your os clipboard. You can save filles as well as text.

**Metadata**

* homepage URL: https://github.com/Slackadays/Clipboard
* source URL: https://github.com/Slackadays/Clipboard
* license: agpl3Only
* platforms: unix

I'm happy to help maintain it.
I tried building it but I'm getting some weird cmake errors that I understand nothing about.
```
 CMake Error at /nix/store/ysiy2fyxlj0q9cm73946zj0dghp72jxp-cmake-3.25.3/share/cmake-3.25/Modules/CMakeDetermineCompilerABI.cmake:57 (try_compile):
       >   Failed to configure test project build system.
       > Call Stack (most recent call first):
       >   /nix/store/ysiy2fyxlj0q9cm73946zj0dghp72jxp-cmake-3.25.3/share/cmake-3.25/Modules/CMakeTestCXXCompiler.cmake:26 (CMAKE_DETERMINE_COMPILER_ABI)
       >   CMakeLists.txt:6 (project)
       >
       >
       > -- Configuring incomplete, errors occurred!
```

I anyone has more knownledge on CMakeList.txt, I'd be happy to help maintain the package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237200
