From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix build on x86_64-darwin
Date: Sat, 09 Sep 2023 18:54:01 +0000
Message-ID: <254277.c1712577845@nixpkgs.nixlore.dev>
In-Reply-To: <254277@nixpkgs.nixlore.dev>
References: <254277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254277#issuecomment-1712577845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is an empty list of patches needed here? And why is this not an issue on Linux machines?

https://github.com/NixOS/nixpkgs/blob/e72d1a3ac4ed85c4acd33259dc8e551d7c108a72/pkgs/development/python-modules/poetry-core/default.nix#L31-L66
