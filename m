From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: track latest gcc
Date: Mon, 04 Apr 2022 08:23:47 +0000
Message-ID: <144467.c1087261154@nixpkgs.nixlore.dev>
In-Reply-To: <144467@nixpkgs.nixlore.dev>
References: <144467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144467#issuecomment-1087261154
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       > configure: WARNING: go not supported for this target
>       > configure: error:
>       > The following requested languages could not be built: go
>       > Supported languages are: c,brig,c,c++,d,fortran,jit,lto,objc,obj-c++
>       For full logs, run 'nix log /nix/store/dbc42snki3zcfv6dlvxg9mlh8wcn79fg-gccgo-11.2.0.drv'.

https://github.com/NixOS/nixpkgs/pull/144467/checks?check_run_id=5809831588

Should we mark it as broken there?
