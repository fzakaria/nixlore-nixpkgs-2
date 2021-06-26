From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 15:31:54 +0000
Message-ID: <126531.c869019007@nixpkgs.nixlore.dev>
In-Reply-To: <126531@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#issuecomment-869019007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely because they are not familiar with our docs system so they felt back
to using relative URLs.

On Sat, 26 Jun 2021, 16:47 Leo, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/doc/manual/release-notes/rl-2111.section.md
> <https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659176429>:
>
> > @@ -16,6 +16,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>
>  - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
>
> +- [vikunja](https://vikunja.io), an to-do list app. Available as
> +  [services.vikunja](options.html#opt-services.vikunja.enable).
>
> It works but it won't check for typos if you use anything other than an
> anchor.
>
> Then I don't understand why the other people used it in this file.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659176429>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY6PBGFGDIHNAHMQAU3TUXSA5ANCNFSM46PGQOTA>
> .
>
