From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 1.1.0 -> 1.1.0
Date: Thu, 19 May 2022 13:51:53 +0000
Message-ID: <172290.c1131720342@nixpkgs.nixlore.dev>
In-Reply-To: <172290@nixpkgs.nixlore.dev>
References: <172290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172290#issuecomment-1131720342
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're holding it wrong :p should work fine with the nixos module or if you pass a config file that sets sensible paths on the command line. But it would be nice to have it work like that too, I'll have a look at improving that.
