From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `.../vim-plugins/update.py` sometimes changes hash and nothing else
Date: Mon, 31 Jan 2022 23:58:40 +0000
Message-ID: <157609.c1026330636@nixpkgs.nixlore.dev>
In-Reply-To: <157609@nixpkgs.nixlore.dev>
References: <157609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157609#issuecomment-1026330636
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does it produce the same hash if you launch it several times ? try removing the cache in ~/.cache/vim-plugin-cache.json
