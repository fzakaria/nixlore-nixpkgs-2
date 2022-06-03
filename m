From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Fri, 03 Jun 2022 09:07:14 +0000
Message-ID: <175939.c1145759705@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#issuecomment-1145759705
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Thanks for the input. I'll discuss this with @flyfloh and retry. :)

There doesn't seem to be a good way to fix lexicon besides sticking to their poetry file. The tests don't succeed. Given that lexicon is broken right now and few people except @flyfloh and me seem to care, I'm also happy with removing it in nixpkgs.
