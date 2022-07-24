From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stdenv:_let_aarch64_use_gcc_=E2=89=A510?=
Date: Sun, 24 Jul 2022 23:10:48 +0000
Message-ID: <108305.c1193412756@nixpkgs.nixlore.dev>
In-Reply-To: <108305@nixpkgs.nixlore.dev>
References: <108305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108305#issuecomment-1193412756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/153329 adding `gcc11` to `nativeBuildInputs` did the trick.
