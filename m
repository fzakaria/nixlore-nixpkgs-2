From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Mon, 18 Jul 2022 18:16:57 +0000
Message-ID: <181802.c1188034595@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1188034595
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And proposed another drive-by cleanup around `configureFlags`: https://github.com/NixOS/nixpkgs/pull/181999
