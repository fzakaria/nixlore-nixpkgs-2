From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syncall: init at 1.5.1
Date: Sun, 21 Apr 2024 11:19:35 +0000
Message-ID: <255361.c2068008062@nixpkgs.nixlore.dev>
In-Reply-To: <255361@nixpkgs.nixlore.dev>
References: <255361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255361#issuecomment-2068008062
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Expectations and intents:
>
> * Most of my upstream patches were merged, I will remove them.
> * [[BUG] Cannot run sync twice on TW<->CalDAV bergercookie/syncall#99](https://github.com/bergercookie/syncall/issues/99) seems to be related to PyYAML version being too recent or too old in nixpkgs.
> * A new tasknw-ng library appeared and fixed many issues with the old generation w.r.t. to how Home-Manager handles our TaskWarrior module.
>
> I will bump syncall to an unstable unreleased version with this in mind and restart the review process on it.

@zimbatm Is there a reason you merged even though I wrote this? :/
