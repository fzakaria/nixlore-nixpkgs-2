From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option failDelay
Date: Fri, 07 Oct 2022 07:41:52 +0000
Message-ID: <186628.c1271230706@nixpkgs.nixlore.dev>
In-Reply-To: <186628@nixpkgs.nixlore.dev>
References: <186628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186628#issuecomment-1271230706
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with these part, but will it be better for `failDelay.delay` to use `int` type instead of `str`, since it represents microseconds ?
