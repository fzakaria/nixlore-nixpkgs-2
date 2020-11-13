From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Fri, 13 Nov 2020 14:13:45 +0000
Message-ID: <103156.c726787068@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-726787068
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hm, what if we had both options available to the users? Can we have this package as well, perhaps under `tor-browser-bundle-bin-mutable` name?
> > I imagine there might be some people who would like to have a mutable Tor Browser installation (i.e. as close to the original Tor Browser). One use case is being able to update immediately via Tor Browser itself.
> 
> Agreed. With #103570 merged, I will close this pr and open a new one for a mutable variant of the tor browser bundle.
> @yurkobb would you like to help maintain it, if it gets merged?

If I can be useful, yes, although my knowledge of the internals of firefox's profiles is near zero. But I can do simple updates I guess.
