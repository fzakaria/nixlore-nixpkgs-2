From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Tue, 03 Aug 2021 19:32:16 +0000
Message-ID: <132538.c892108483@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-892108483
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dunno what's idiomatic with passthru and all that, but this is much better than the special-casing I was doing for gold on windows in https://github.com/NixOS/nixpkgs/pull/132199.
