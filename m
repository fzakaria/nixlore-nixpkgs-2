From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub - add ipv6 support
Date: Sat, 19 Mar 2022 18:33:24 +0000
Message-ID: <164713.c1073059375@nixpkgs.nixlore.dev>
In-Reply-To: <164713@nixpkgs.nixlore.dev>
References: <164713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164713#issuecomment-1073059375
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I haven't thought about the other service, need better read the nix files,..
It would be also necessary for DB connections, but I saw that currently seahub only supports sqlite :/
If that is planed in the "near" future, I would also let it in for seaf-server.

By the way, nice migration "workaround" for the database!
