From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Tue, 02 Jun 2020 03:30:18 +0000
Message-ID: <89315.c637249108@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-637249108
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `export LESS=-r`?

On 2 June 2020 1:45:16 GMT+03:00, Gregor Alexandru <notifications@github.com> wrote:
>Hm. It seems to be my version of `less` is bundled as part of the `busybox` multi-call executable. Is this normal? My `man`, `ls` etc are also.
>
>--
>You are receiving this because you commented.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-637164421
