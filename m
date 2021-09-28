From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 returns 404 when downloading driver
Date: Tue, 28 Sep 2021 21:25:27 +0000
Message-ID: <139559.c929637277@nixpkgs.nixlore.dev>
In-Reply-To: <139559@nixpkgs.nixlore.dev>
References: <139559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139559#issuecomment-929637277
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it was fixed in #135142 but wasn't backported i now added the backport label so it will be backported
> 
> btw @kylesferrazza there's a update available but it changed the structure of the package therefore i will not update it

Thanks for setting up the backport, @Artturin. I no longer have a canon printer for testing this so don't want to try to update to the new structure without being sure that I didn't break anything. Feel free to give it a go yourself (and replace me as maintainer) if you'd like.
