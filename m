From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: systemd initrd improvements
Date: Sat, 30 Apr 2022 12:26:20 +0000
Message-ID: <171021.c1113980448@nixpkgs.nixlore.dev>
In-Reply-To: <171021@nixpkgs.nixlore.dev>
References: <171021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171021#issuecomment-1113980448
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct .link units are part of udev. Not networkd. This is also pointed
out in the manpage systemd.link

On Sat, 30 Apr 2022, 14:20 Janne Heß, ***@***.***> wrote:

> @dasJ <https://github.com/dasJ> requested your review on: #171021
> <https://github.com/NixOS/nixpkgs/pull/171021> nixos/udev: systemd initrd
> improvements.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/171021#event-6527996912>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI422ANJCAQ3ERV2KSDVHUQQPANCNFSM5UYJD4LQ>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
