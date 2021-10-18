From: "dzlandis" <dzlandis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libatomic.so.1 not found
Date: Mon, 18 Oct 2021 08:36:19 +0000
Message-ID: <142065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142065
X-GitHub-Login: dzlandis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for suggesting this package is because some nodejs packages require it for some reason.

**Project description**
Support library providing __atomic built-in functions. 
When an atomic call cannot be turned into lock-free instructions, GCC will make calls into this library.

**Metadata**

* homepage URL: https://pkgs.org/download/libatomic1
* source URL:  http://archive.ubuntu.com/ubuntu/pool/main/g/gcc-10/libatomic1_10-20200411-0ubuntu1_amd64.deb
* license: N/A
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142065
