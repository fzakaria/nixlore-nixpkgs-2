From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waynergy: 0.0.13 -> 0.0.14
Date: Fri, 02 Dec 2022 11:48:26 +0000
Message-ID: <204091.r1202384257@nixpkgs.nixlore.dev>
In-Reply-To: <204091@nixpkgs.nixlore.dev>
References: <204091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204091#pullrequestreview-1202384257
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
[nix-shell:~/.cache/nixpkgs-review/pr-204091]$ ./results/waynergy/bin/waynergy -v
./results/waynergy/bin/waynergy version 0.0.14

[nix-shell:~/.cache/nixpkgs-review/pr-204091]$ ./results/waynergy/bin/waynergy --help
./results/waynergy/bin/waynergy: Synergy client for wayland compositors

USAGE: ./results/waynergy/bin/waynergy [-h|--help] [-v|--version] [-b|--backend backend] [-c|--host host] [-p|--port port] [-W|--width width] [-H|--height height] [-N|--name name] [-l|--logfile file] [-L|--loglevel level] [-n|--no-clip] [-e|--enable-crypto] [-E|--disable-crypto] [-t|--enable-tofu] [--fatal-none] [--fatal-ebad] [--fatal-ebsy] [--fatal-timeout]
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
