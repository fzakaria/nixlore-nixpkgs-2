From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sat, 26 Nov 2022 08:20:34 +0000
Message-ID: <201798.c1328004405@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1328004405
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, disregard that last comment; I guess my eyes glazed over this part:

> directly downloading things from pypi and vendoring them.

If this is the crux of the matter, something like a `requirements.txt` in there to use as a basis, we can probably sort something out in pretty short order, I'd guess.
