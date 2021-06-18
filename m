From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gegl is broken on aarch64-linux
Date: Fri, 18 Jun 2021 12:57:52 +0000
Message-ID: <127347.c864018965@nixpkgs.nixlore.dev>
In-Reply-To: <127347@nixpkgs.nixlore.dev>
References: <127347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127347#issuecomment-864018965
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or removing arch from meta.platforms. Though really, nothing should be
using such ancient version these days.

On Fri, 18 Jun 2021, 14:55 Las, ***@***.***> wrote:

> Considering it's abandonware since there's a new version, not resolving it
> and just setting it as broken is perhaps best.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/127347#issuecomment-864017409>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEYZ3UO6GJLWMD7NVFH3TTM63XANCNFSM465TXG6Q>
> .
>
