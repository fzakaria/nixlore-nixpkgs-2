From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak postgrest dependencies
Date: Mon, 11 Jul 2022 15:42:35 +0000
Message-ID: <181110.c1180570124@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110#issuecomment-1180570124
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applied `configurator-pg`/`hasql-cimplicits` change as [6436977](https://github.com/NixOS/nixpkgs/commit/643697757d0a452b2cfe70b77d551159e00ddfa0) on `haskell-updates`.

Thanks! Unfortunately I had missed that the tests need to be skipped due to postgres in that first commit.
