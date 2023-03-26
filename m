From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.mutter: 43.3 -> 43.4
Date: Sun, 26 Mar 2023 06:38:10 +0000
Message-ID: <223106.c1484009951@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106#issuecomment-1484009951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, https://gitlab.gnome.org/GNOME/mutter/-/issues/2690 sounds especially
annoying. But given that it will be there in 44, I guess we will have to
suffer through it either way.

I am fine with resolving conflicts. If the patch is part of an oldstable
release, bumping that would be preferred.

On Sun, 26 Mar 2023, 01:38 Bobby Rong, ***@***.***> wrote:

> ***@***.**** approved this pull request.
>
> Yeah I am aware of this a month ago
> <https://github.com/NixOS/nixpkgs/pull/217068#discussion_r1112439161> and
> I am utACKing this as long as jtojnar is okay to resolve merge conflicts
> for GNOME 44 PR <//github.com/NixOS/nixpkgs/pull/218143>. Though 43.4
> <https://gitlab.gnome.org/GNOME/mutter/-/compare/43.3...43.4> should
> actually address this as well so you don't need to fetch so many patches.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/223106#pullrequestreview-1357921270>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY4JXELIV66MXCEMBWTW56FXPANCNFSM6AAAAAAWHUSXEE>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
