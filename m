From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: allow fqdn hostname output
Date: Sun, 26 Mar 2023 12:33:45 +0000
Message-ID: <223214.c1484083351@nixpkgs.nixlore.dev>
In-Reply-To: <223214@nixpkgs.nixlore.dev>
References: <223214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223214#issuecomment-1484083351
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we get this from HOSTNAME or some nixos config?

Yeah, I am thinking the same thing. `networking.fqdnOrHostName` can be used to set `HOST`.
