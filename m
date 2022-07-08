From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Fri, 08 Jul 2022 14:37:06 +0000
Message-ID: <180018.c1179062077@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#issuecomment-1179062077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear, the problematic "fixing" you refer to is `NIX_LDFLAGS` and `sys_lib_search_path` introduced in [f1166e0](https://github.com/NixOS/nixpkgs/commit/f1166e0bbbc5b2ab0b39a622499223dcfe9b467a), not the `s_/usr/bin/file_file_g` introduced in [97c4382](https://github.com/NixOS/nixpkgs/commit/97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be), right?

Correct.
