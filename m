From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Mon, 16 Oct 2023 22:29:52 +0000
Message-ID: <260255.c1765372633@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1765372633
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, retrospectively, I agree

Le lun. 16 oct. 2023, 23:26, Yureka ***@***.***> a écrit :

> In my opionion changing the default package used by the module is
> dangerous. This needs an improvement in the module to choose the default
> version based on stateVersion, or even require the user to set the version
> manually.
> That's why I'm sceptical about changing the default.
>
> 17 Oct 2023 00:05:43 Emily ***@***.***>:
>
> >
> > @emilylange[https://github.com/emilylange] requested your review on:
> #260255[https://github.com/NixOS/nixpkgs/pull/260255] garage_0_7: drop,
> garage_0_9: init at 0.9.0.
> >
> > —
> > Reply to this email directly, view it on GitHub[
> https://github.com/NixOS/nixpkgs/pull/260255#event-10671141053], or
> unsubscribe[
> https://github.com/notifications/unsubscribe-auth/AURNSZORQCQUTSVUTRKVLBLX7WVTNAVCNFSM6AAAAAA52T4PK6VHI2DSMVQWIX3LMV45UABCJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XDWMJQGY3TCMJUGEYDKMY].
>
> > You are receiving this because your review was requested.
> > [Tracking image][
> https://github.com/notifications/beacon/AURNSZLY3TE4FX5AGWM5HWDX7WVTNA5CNFSM6AAAAAA52T4PK6WGG33NNVSW45C7OR4XAZNWJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XKUY3PNVWWK3TUL5UWJTYAAAAAE7AMWC6Q.gif]
>
> >
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1765369065>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDCMHH5IW4G7HCH3RTX7WYBLAVCNFSM6AAAAAA52T4PK6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTONRVGM3DSMBWGU>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
