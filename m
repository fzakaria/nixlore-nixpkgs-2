From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm detects a node version different from the one in the shell
Date: Mon, 21 Aug 2023 16:54:05 +0000
Message-ID: <250427.c1686689938@nixpkgs.nixlore.dev>
In-Reply-To: <250427@nixpkgs.nixlore.dev>
References: <250427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250427#issuecomment-1686689938
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also make a PR to update thibgs yourself if you find that its missing a version that you really want.
- get at the root of nixpkgs and pull latest master
- run "./pkgs/development/node-packages/generate.sh"
It takes about an hour on a beefy machine.
Feel free to tag me and i will be happy yo help you get it merged.
