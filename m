From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: unconditionally apply the patch to fix PIE linkage on musl
Date: Wed, 11 Jan 2023 22:20:10 +0000
Message-ID: <210258.c1379559432@nixpkgs.nixlore.dev>
In-Reply-To: <210258@nixpkgs.nixlore.dev>
References: <210258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210258#issuecomment-1379559432
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.gawk pkgsStatic.gawk
