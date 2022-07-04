From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.typogrify: reduce dependencies
Date: Mon, 04 Jul 2022 23:02:13 +0000
Message-ID: <180120.c1174447133@nixpkgs.nixlore.dev>
In-Reply-To: <180120@nixpkgs.nixlore.dev>
References: <180120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180120#issuecomment-1174447133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The django/jinja-related functionality should still work fine since envs where a web app uses them would have these available anyway, right?

Yes, I would think so. I only tested all packages directly depending on typogrify though.
