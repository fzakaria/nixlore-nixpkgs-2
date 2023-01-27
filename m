From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Fri, 27 Jan 2023 22:48:13 +0000
Message-ID: <210004.c1407162693@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1407162693
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More fallout:
- [x] `d-seams`, `llvmPackages_rocm.compiler-rt`: https://github.com/NixOS/nixpkgs/pull/213021
- [x] `dmd`: https://github.com/NixOS/nixpkgs/pull/213141
- [x] `fluxus`: https://github.com/NixOS/nixpkgs/pull/213160
- [x] `godot-export-templates`: (fixed with `godot`?)
- [x] `ipxe`: https://github.com/NixOS/nixpkgs/pull/213106
- [x] `rhvoice`: https://github.com/NixOS/nixpkgs/pull/213117
- [x] `wimboot`: https://github.com/NixOS/nixpkgs/pull/213108
