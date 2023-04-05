From: "jrolfs" <jrolfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix build on darwin
Date: Wed, 05 Apr 2023 21:21:37 +0000
Message-ID: <219412.c1498178793@nixpkgs.nixlore.dev>
In-Reply-To: <219412@nixpkgs.nixlore.dev>
References: <219412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219412#issuecomment-1498178793
X-GitHub-Login: jrolfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know, one thing I failed to explicitly mention is that I'm using [**nix-darwin**](https://github.com/LnL7/nix-darwin), and I'm honestly not sure what effect that has on `xvfb-run.meta.available`. I'm happy to open a PR with this change or dig deeper into any of this. Just let me know.
