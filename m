From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 13 Dec 2020 17:01:45 +0000
Message-ID: <105560.c744036859@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-744036859
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> blind shot: do you have `EAP-PEAP-ServerDomainMask` (or the equivalent for your setup, i.e. `EAP-TLS-*`, `EAP-TTLS-*`) set (and to the correct value)?
> and also are you using `iwd` standalone or with networkmanager?
> 

Thanks for the helpful info. I believe I had it set, but I'm happy to try again. My setup is without Networkmanager in both cases, iwd and wpa_sup.

I'll come back with results, probably around the middle of next week.
