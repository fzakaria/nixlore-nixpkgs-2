From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.22.08 -> 6.24.00
Date: Mon, 07 Jun 2021 15:15:48 +0000
Message-ID: <125802.c856023220@nixpkgs.nixlore.dev>
In-Reply-To: <125802@nixpkgs.nixlore.dev>
References: <125802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125802#issuecomment-856023220
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the reply, it looks like using the built-in `llvm`-`clang` combo is the way to go? Otherwise we need to patch and build an external version of `clang`.
