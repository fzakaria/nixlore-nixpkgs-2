From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.8.3, 8.8.4, 8.10.1: disable profiled builds on aarch64 to avoid 2GB output limit (backport)
Date: Fri, 31 Jul 2020 20:30:39 +0000
Message-ID: <94372.c667343745@nixpkgs.nixlore.dev>
In-Reply-To: <94372@nixpkgs.nixlore.dev>
References: <94372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94372#issuecomment-667343745
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, for those that rely on profiled builds it will.

On Fri, Jul 31, 2020, 21:52 Gabor Greif <notifications@github.com> wrote:

> @domenkozar <https://github.com/domenkozar> Is this a good idea? Can it
> break stuff on the release branch?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/94372#issuecomment-667322707>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA63AZYRGLGM5KMB4VMD6TR6MOIDANCNFSM4PQZP4LQ>
> .
>
