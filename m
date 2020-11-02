From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.6.0 -> 1.6.2
Date: Mon, 02 Nov 2020 23:53:27 +0000
Message-ID: <102057.c720791682@nixpkgs.nixlore.dev>
In-Reply-To: <102057@nixpkgs.nixlore.dev>
References: <102057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102057#issuecomment-720791682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 if it's broken currently on master, we should just make this a linux only package.
> 
> Do you mind trying to build it on master?

Already broken in 1.6.0 and adding luajit does not fix the build error described in https://github.com/NixOS/nixpkgs/pull/102556.
