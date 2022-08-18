From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Thu, 18 Aug 2022 06:25:02 +0000
Message-ID: <187068.c1219085135@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1219085135
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC seems to have fixed the offending code: https://github.com/gcc-mirror/gcc/commit/72a29376c63172540576bd9b1d20f5c7c0e42cf3#diff-19b4c901fc006983ab2e0f00669b2616f47ceb57105ff505a1c8df5997e1c187
