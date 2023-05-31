From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 08:29:09 +0000
Message-ID: <234814.c1569734641@nixpkgs.nixlore.dev>
In-Reply-To: <234814@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#issuecomment-1569734641
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Running it in prod seems to have fixed my issue, at least, I don't see the error in the log.
> 
> @RaitoBezarius Do the logs work? :)

Users confirmed retrieving their old logs and new logs get written indeed.

> Ryan, are you okay with the weird author dates on these commits (first one was authored after second one)? If so, then I'm just going to merge this, but a part of me wants to fix them. It probably doesn't matter too much, though.

Whatever is the easiest for you, I'm not super bothered by this, if I were to find commits like this in nixpkgs, I'd just imagine some reordering happened here and that's it. I can do it for you if you prefer :).

> (Also waiting on @lilyinstarlight, I think she wanted to take a look, but I don't _expect_ there to be any issues? This is kinda something we should land quickly anyways, if possible.)

I think it's good Lily take a look to it, we can do follow up if needed, as I plan to release in the evening, the fastest we get it, the better it is :).
