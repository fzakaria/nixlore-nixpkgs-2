From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 06 Sep 2023 20:32:02 +0000
Message-ID: <253687.c1709063515@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-1709063515
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @dotlambda what's the rush if you are not using plausible?
> 
> 2.0.0 allows using `npmConfigHook` and thus I was able to delete thousands of lines of vendored code.

Got it! How about I finish https://github.com/NixOS/nixpkgs/pull/229201 tonight, we merge it and this way once pulled into your PR you will have fixed test too and we have 1.5.1 in history too. Best of both worlds. Happy not to do this if you have a strong preference, just a suggestion for the reasons I mentioned earlier.
