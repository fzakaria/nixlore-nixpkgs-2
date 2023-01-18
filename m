From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Wed, 18 Jan 2023 19:30:14 +0000
Message-ID: <211126.c1387649352@nixpkgs.nixlore.dev>
In-Reply-To: <211126@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#issuecomment-1387649352
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `llvm12` by avoiding plugin use for `wasi` default targets.
