From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: #209870 broke `llvmPackages_rocm.clang`
Date: Tue, 11 Apr 2023 17:50:16 +0000
Message-ID: <225780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225780
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also same-looking issue in `llvmPackages_rocm` but not in other llvmPackages versions that we build.  (I just confirmed that the PR doesn't fix it and reverting glibc upgrade doesn't fix it.  It sounds possible that this PR triggered them.)  Build links:

> https://hydra.nixos.org/build/214886749
> https://hydra.nixos.org/build/215014044

_Originally posted by @vcunat in https://github.com/NixOS/nixpkgs/issues/209870#issuecomment-1501714553_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225780
