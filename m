From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Sun, 10 Jul 2022 13:19:24 +0000
Message-ID: <180952.c1179727773@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1179727773
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit off topic but pam_systemd already supports systemd-userdb. Why a new
pam module?

On Sun, 10 Jul 2022, 11:33 Erin, ***@***.***> wrote:

> (My motivation for this is that I have a PAM module
> <https://github.com/erincandescent/pam_sduserdb> which depends upon
> userdbd)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1179692654>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI2NDWNU3DLBLRV4TIDVTKKHVANCNFSM53EXLFPQ>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
