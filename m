From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 04 Mar 2022 13:27:25 +0000
Message-ID: <162607.c1059161840@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1059161840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not happy with duplicating the exact same change 11 times with this commit, but I fear that's the style the different LLVM versions are handled in nixpkgs. So I think getting rid of the duplication would be out of scope here, if it is desirable at all.

Out of scope but I wouldn't mind if some of this stuff gets deduplicated.
