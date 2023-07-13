From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Thu, 13 Jul 2023 10:37:00 +0000
Message-ID: <242920.c1633990156@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-1633990156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current libxslt version also supports CMake so you could try switching
to that if you prefer that flavour of hell.

On Thu, 13 Jul 2023, 10:17 Sandro, ***@***.***> wrote:

> We both know not much about autoconf scripting hell, so this will probably
> take a while to complete
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-1633782103>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEYZUYJX5NLIINWXIO3DXP6VINANCNFSM6AAAAAA2GRC2WE>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
