From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Wed, 06 Mar 2024 15:55:36 +0000
Message-ID: <171140.c1981195479@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#issuecomment-1981195479
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, this now requires first entering an empty
> > password before being prompted for a fingerprint.
> 
> This is a downgrade IMO.
> 
> Maybe something like [#171136 (comment)](https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1627779037) would work better.

I mean, no one made a config PR yet sadly...
