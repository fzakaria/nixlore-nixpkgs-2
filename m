From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Sat, 16 Sep 2023 14:23:38 +0000
Message-ID: <214524.c1722241060@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1722241060
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found the problem, and the "obvious" solution as well, you can find it here https://github.com/NixOS/nixpkgs/issues/255487 @pwaller
