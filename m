From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.18.1 -> 1.19.0
Date: Wed, 14 Jun 2023 21:43:38 +0000
Message-ID: <235474.c1592028546@nixpkgs.nixlore.dev>
In-Reply-To: <235474@nixpkgs.nixlore.dev>
References: <235474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235474#issuecomment-1592028546
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd. 1.20 segfaults on mac if built with llvm 15 (which it's based on), but not with llvm 14
https://github.com/ispc/ispc/releases/tag/v1.20.0
