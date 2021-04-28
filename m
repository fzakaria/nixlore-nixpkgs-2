From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libminc: hdf5 -> hdf5_1_10
Date: Wed, 28 Apr 2021 00:03:24 +0000
Message-ID: <119572.c828040669@nixpkgs.nixlore.dev>
In-Reply-To: <119572@nixpkgs.nixlore.dev>
References: <119572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119572#issuecomment-828040669
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highly likely, but I haven’t tested

On Tuesday, 27 April 2021, Drew ***@***.***> wrote:

> @bcdarwin <https://github.com/bcdarwin> any thoughts on if this would
> work with hdf5 v1.10.6? pythonPackages.tables is broken with v1.10.7 (the
> current version), so I was proposing in #119258
> <https://github.com/NixOS/nixpkgs/pull/119258> to revert hdf5_1_10 to
> v1.10.6, because libminc && pythonPackages.tables seem to be the only
> packages using hdf5_1_10.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/119572#issuecomment-827854736>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABICNBORAWPAZIEKB3X2H3TK4EYXANCNFSM43AIUVJQ>
> .
>
