From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Wed, 09 Dec 2020 16:43:48 +0000
Message-ID: <105560.c741896482@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-741896482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Issue description
> 
> Replacing `wpa_supplicant` by `iwd` in the minimal iso image would slightly reduce size (assuming that something like #105559 get merged), while improving general user experience while installing.
> Generally `iwd` is in many (all?) ways superior to the old wpa_supplicant based infrastructure these days..

The ncurses ui is a lot more user friendly than what wpa_supplicant offers.
