From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemonsay: unstable-2021-10-05 -> 1.0.0
Date: Tue, 25 Oct 2022 06:39:14 +0000
Message-ID: <197605.c1290055663@nixpkgs.nixlore.dev>
In-Reply-To: <197605@nixpkgs.nixlore.dev>
References: <197605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197605#issuecomment-1290055663
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nixpkgs-review pr 197605 

[nix-shell:~/.cache/nixpkgs-review/pr-197605]$ ./results/pokemonsay/bin/pokemonsay test

[nix-shell:~/.cache/nixpkgs-review/pr-197605]$ ./results/pokemonsay/bin/pokemonthink test
```

Both commands have hung for me on x86_64 NixOS
