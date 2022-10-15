From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packDir still can't build with 2 variations of the same plugin
Date: Sat, 15 Oct 2022 17:57:21 +0000
Message-ID: <196145.c1279794804@nixpkgs.nixlore.dev>
In-Reply-To: <196145@nixpkgs.nixlore.dev>
References: <196145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196145#issuecomment-1279794804
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could add a hook to grammars so that we can add them as build dependencies and collect them when generating the neovim wrapper ?
