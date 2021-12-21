From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin: can't install, depends on outdated openssl version
Date: Tue, 21 Dec 2021 18:06:24 +0000
Message-ID: <150842.c998987509@nixpkgs.nixlore.dev>
In-Reply-To: <150842@nixpkgs.nixlore.dev>
References: <150842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150842#issuecomment-998987509
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is overridden:

https://github.com/NixOS/nixpkgs/blob/9e624dea71a5479cb8ca6f014ef2763a6400dff4/pkgs/top-level/all-packages.nix#L33009-L33011
