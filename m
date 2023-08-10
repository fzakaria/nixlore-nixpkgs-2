From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.61 -> 2.1.65
Date: Thu, 10 Aug 2023 13:50:07 +0000
Message-ID: <229480.c1673263206@nixpkgs.nixlore.dev>
In-Reply-To: <229480@nixpkgs.nixlore.dev>
References: <229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229480#issuecomment-1673263206
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up @mohe2015! I appreciate the info.

It's broken for me too, both on nixos-unstable (X + Anki 2.1.61) and with this PR.
Which hey, nice, that means I can reproduce it :D

I think that means it's not related to this PR specifically, but rather the broader package.
As such, I'll look into it separately.

I filed an issue for that: https://github.com/NixOS/nixpkgs/issues/248357
