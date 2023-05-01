From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Mon, 01 May 2023 14:32:17 +0000
Message-ID: <220168.c1529778751@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1529778751
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also getting this ( besides plasmashell ) on kstart and others ( like for example `konsole --help`, `dolphin --help`, etc )

Only workaround is that if I do `steam-run kstart` or `steam-run plasmashell -v`, the segfault does not happen
