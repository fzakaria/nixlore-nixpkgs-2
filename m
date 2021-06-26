From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 14:44:24 +0000
Message-ID: <126531.c869012977@nixpkgs.nixlore.dev>
In-Reply-To: <126531@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#issuecomment-869012977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works but it won't check for typos if you use anything other than an
anchor.

On Sat, 26 Jun 2021, 16:35 Leo, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/doc/manual/release-notes/rl-2111.section.md
> <https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659175180>:
>
> > @@ -16,6 +16,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>
>  - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
>
> +- [vikunja](https://vikunja.io), an to-do list app. Available as
> +  [services.vikunja](options.html#opt-services.vikunja.enable).
>
> Are you sure? It works for me when I build the docs.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659175180>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY6QVEXARDRA2WYLEMDTUXQTNANCNFSM46PGQOTA>
> .
>
