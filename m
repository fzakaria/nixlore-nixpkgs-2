From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407) #101214
Date: Mon, 02 Nov 2020 14:47:56 +0000
Message-ID: <102477.c720516813@nixpkgs.nixlore.dev>
In-Reply-To: <102477@nixpkgs.nixlore.dev>
References: <102477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102477#issuecomment-720516813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, the https://hydra.nixos.org/queue-summary page doesn't show me a row for `aarch64-linux`.
@vcunat Did it change for you?

I'm also seeing a lot of aborted build like this https://hydra.nixos.org/build/129460097, so I'm not sure if those builds can even succeed at this time.
