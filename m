From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 9.4.0 -> 9.5.1
Date: Tue, 20 Jun 2023 09:29:50 +0000
Message-ID: <238640.c1598435557@nixpkgs.nixlore.dev>
In-Reply-To: <238640@nixpkgs.nixlore.dev>
References: <238640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238640#issuecomment-1598435557
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That output dosn't look correct:
> > ```
> > ./result/bin/gitkraken
> > DRI driver not from this Mesa build ('23.1.1' vs '23.1.2')
> > failed to bind extensions
> > DRI driver not from this Mesa build ('23.1.1' vs '23.1.2')
> > failed to bind extensions
> > DRI driver not from this Mesa build ('23.1.1' vs '23.1.2')
> > failed to bind extensions
> > DRI driver not from this Mesa build ('23.1.1' vs '23.1.2')
> > failed to bind extensions
> > ```
> 
> When are you getting this error? Since I'm currently using this as an overlay and don't see that issue.

I'm already on unstable and updated yesterday before i started doing PR reviews.
