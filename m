From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 19:39:28 +0000
Message-ID: <132309.c891282461@nixpkgs.nixlore.dev>
In-Reply-To: <132309@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#issuecomment-891282461
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz
> 
> A last thing: the commit message
> 
> > Fixes #68937
> 
> is not necessary, and can be confusing.
> 
> The `#` numbers are Github-specific, and it is not a good practice to put this info. If, e.g., we are faced with the necessity of a migration to a new server, a message like "Fixes #68937" becomes meaningless.
> 
> Just remove it.

Good point. I've removed it.
