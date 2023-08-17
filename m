From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Thu, 17 Aug 2023 23:42:37 +0000
Message-ID: <247475.c1683119261@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1683119261
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, apologies, I am tired and I concluded on the basis that the
title was sufficient to determine the change.

Well, I will say that I don't really agree with this type of change for the
reasons explained earlier. Maybe before it was possible to have this pace
and it made sense, at least, since I am aware of more Nix breakages and
some of them are serious and can go unfixed for a very long time, I'd
really appreciate if we didn't move fast on the stable attribute.

If you need me to come forward an official policy on the matter, I can in
the next weeks.

Le ven. 18 août 2023 à 01:23, zowoq ***@***.***> a écrit :

> I don't think we moved to fast here, if anything we moved slower than
> usual. #188777 <https://github.com/NixOS/nixpkgs/pull/188777>, #204841
> <https://github.com/NixOS/nixpkgs/pull/204841>, #211290
> <https://github.com/NixOS/nixpkgs/pull/211290>
>
> I don't understand what are you referring at. Those are initialization
> PRs, not stable bumps.
>
> I am not comfortable with moving nixVersions.stable too quickly, what you
> cited is not relevant to that point.
>
> They are initialization and stable bumps, don't see how they are not
> relevant.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1683104351>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRAF7LG7G6DC5GXUHHDXV2RWFANCNFSM6AAAAAA3FXTMRQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
