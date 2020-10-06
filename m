From: "azirila" <azirila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 17.0.6 -> 17.0.9, 18.0.7 -> 18.0.9, 19.0.1 -> 19.0.3
Date: Tue, 06 Oct 2020 16:28:10 +0000
Message-ID: <97751.c704397505@nixpkgs.nixlore.dev>
In-Reply-To: <97751@nixpkgs.nixlore.dev>
References: <97751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97751#issuecomment-704397505
X-GitHub-Login: azirila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I was forgetton to tell that nextcloud is running on ubuntu 18, do you have
a manual where and how to change it?

Thank you for your corporation.

Greetz
Azirila

Op di 6 okt. 2020 17:43 schreef Maximilian Bosch <notifications@github.com>:

> You should be able to do this by declaring services.nextcloud.package =
> pkgs.nextcloud18; in your NixOS config.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/97751#issuecomment-704361457>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AIS4MKJ3C7BXVI4ZBOSGOZLSJM3JLANCNFSM4RHDAFLQ>
> .
>
