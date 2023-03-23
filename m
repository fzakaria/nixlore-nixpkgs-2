From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20220429 -> 20230407
Date: Thu, 23 Mar 2023 21:13:39 +0000
Message-ID: <222716.c1481919537@nixpkgs.nixlore.dev>
In-Reply-To: <222716@nixpkgs.nixlore.dev>
References: <222716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222716#issuecomment-1481919537
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've sent them a valgrind report, we'll see how it goes :)
>
> Anyways, I'm not very keen on merging this considering that I managed to crash this in <60s (not, I'm not exaggerating and yes it's a personal record). Also, the changelog already warns about a lot of internal changes and another related issue was linked in my issue (though it's seemingly unrelated), so I'd suggest to wait and let the dust settle a bit.

Yeah, UBSAN reported some stuff on my side.
I think they are processing the crashes, Archlinux upgraded on their side.
