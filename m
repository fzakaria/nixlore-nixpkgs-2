From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 15 Aug 2020 02:24:36 +0000
Message-ID: <95369.c674335350@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-674335350
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty awesome feedback, I'll submit a new version in a few days.

Thanks @malarorn

On Fri, 14 Aug 2020 at 5:58 PM maralorn <notifications@github.com> wrote:

> *@maralorn* commented on this pull request.
> ------------------------------
>
> In pkgs/servers/hasura/default.nix
> <https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470897566>:
>
> >
> -  pkgs = haskell.packages.ghc865.override {
> +  pkgs = haskell.packages.ghc8101.override {
>
> GHC 8.8 will stay the default compiler for the 20.09 release, btw.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470897566>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAANNVYTXFNKMFZOPPCYCRDSAW6QRANCNFSM4P62W7GQ>
> .
>
