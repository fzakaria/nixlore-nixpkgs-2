From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: drop dangling fping6 suid swapper
Date: Mon, 20 Sep 2021 09:08:04 +0000
Message-ID: <138609.c922751206@nixpkgs.nixlore.dev>
In-Reply-To: <138609@nixpkgs.nixlore.dev>
References: <138609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138609#issuecomment-922751206
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will need to be manually backported to 21.05?  There's no fping6 there either.
