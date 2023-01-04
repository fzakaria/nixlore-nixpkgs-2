From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roc-toolkit: add sox support
Date: Wed, 04 Jan 2023 17:52:18 +0000
Message-ID: <156892.c1371240245@nixpkgs.nixlore.dev>
In-Reply-To: <156892@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892#issuecomment-1371240245
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't speak for @chaoticryptidz, but if you do `roc-send -L` to list drivers right now:
```terminal
% roc-send -L
supported device drivers:
  pulse

supported file drivers:
```
this will probably add a source other than pulse, then. but as i said, i'm not really sure what they meant
