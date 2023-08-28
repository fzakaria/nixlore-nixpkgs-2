From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Mon, 28 Aug 2023 23:29:29 +0000
Message-ID: <202526.c1696560693@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1696560693
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, in NixOS, we decided to postpone as no one came with compelling
evidence that v2 provides serious benefits.

I am trying to assemble a recent unstable v2 and v3 system and build a
"relevant" benchmark to see what's going on.

But it takes time and resources.

In the meantime, there's no reason to break older hardware I suppose.

Le mar. 29 août 2023 à 02:26, Sergey Vinokurov ***@***.***> a
écrit :

> I'd be intrerested to revisit reasons of other distros for switching to
> x86-64-v2, e.g. RedHat. Do they apply in NixOs' case? Or are they
> completely unapplicable to the NixOs? It's "do it because everyone else is
> doing it" kind of argument, but my point is why is everyone else doing it?
> They stand dropping support for old hardware just like NixOs does but still
> they decide to go ahead. What makes NixOs's situation different from
> everyone else's?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1696558456>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRHTFF4Y6VGVGFERS2TXXUSKRANCNFSM6AAAAAASI77324>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
