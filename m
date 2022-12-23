From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Fri, 23 Dec 2022 11:01:14 +0000
Message-ID: <167064.c1363851899@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#issuecomment-1363851899
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to say that, while I don't have strong opinions either way, the documentation definitely needs to be updated to at least mention that the default is not `[]`, and perhaps that it needs `mkForce` to be changed (as opposed to extended).

> would you be more open to a documentation PR

Documentation is **always** welcome.
