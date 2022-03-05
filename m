From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Sat, 05 Mar 2022 07:20:28 +0000
Message-ID: <162607.c1059711680@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1059711680
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think deduplication would need a larger discussion in terms of whether people who do LLVM updates expect significant changes in build procedures between versions in the future.
