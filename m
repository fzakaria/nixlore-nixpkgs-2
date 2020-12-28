From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Mon, 28 Dec 2020 22:25:15 +0000
Message-ID: <107783.c751882910@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-751882910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It checks twice a day what to build and builds only what is necessary.
Nothing wrong here.

On Mon, 28 Dec 2020, 23:17 Fabián Heredia Montiel, <notifications@github.com>
wrote:

> Just as a heads up, it seems like the staging-next hydra job runs too
> often and currently has 2 runs building the world:
> https://hydra.nixos.org/jobset/nixpkgs/staging-next (
> https://hydra.nixos.org/eval/1638082 and
> https://hydra.nixos.org/eval/1637973 )
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-751881056>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ333YDIJPVJFVNGQWZTSXD7WJANCNFSM4VLWPFEQ>
> .
>
