From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git subcommands display uncolored output in all terminals under xfce
Date: Mon, 01 Jun 2020 19:32:27 +0000
Message-ID: <89315.c637059358@nixpkgs.nixlore.dev>
In-Reply-To: <89315@nixpkgs.nixlore.dev>
References: <89315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89315#issuecomment-637059358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on xterm, if you'd run:
```
eval "$(dircolors)"
```

I expect colors to work for you.
