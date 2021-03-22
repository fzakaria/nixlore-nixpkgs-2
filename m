From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: fix license
Date: Mon, 22 Mar 2021 02:54:12 +0000
Message-ID: <117048.c803726730@nixpkgs.nixlore.dev>
In-Reply-To: <117048@nixpkgs.nixlore.dev>
References: <117048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117048#issuecomment-803726730
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > According to official documentation (http://www.mirbsd.org/TaC-mksh.txt), mksh
> > licensing changes according to build-time configuration. According to it, the
> > license was changed.
> 
> I think we should just list all possible variations and add a comment to check their documentation for details.

Well, I think that there is a case for "multi-licensed works". But, by talking with the upstream developers, the license is indeed a combination of all these things (miros+isc+unicode).
