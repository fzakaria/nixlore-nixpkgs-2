From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Mon, 01 Jun 2020 18:33:22 +0000
Message-ID: <89315.c637032446@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-637032446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the output of `dircolors` on the terminals you tested? I think you should also try `eval "$(dircolors)"`.
