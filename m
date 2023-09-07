From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Thu, 07 Sep 2023 01:49:06 +0000
Message-ID: <253760.c1709345943@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1709345943
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but I wonder if the bootstrap tools should be updated as part of
this change "atomically"

Le jeu. 7 sept. 2023 à 03:46, Hubert Jasudowicz ***@***.***>
a écrit :

> If my understanding is correct the change itself won't trigger any
> rebuilds since the bootstrap tools are updated manually? 🤔
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1709343232>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDNUYVUSFOA3TZO2CLXZERO3ANCNFSM6AAAAAA4OEVSEA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
