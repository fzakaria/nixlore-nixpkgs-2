From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Mon, 12 Dec 2022 11:46:26 +0000
Message-ID: <205643.c1346336096@nixpkgs.nixlore.dev>
In-Reply-To: <205643@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643#issuecomment-1346336096
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it (implicitly, but still) tells readers of the TOC something about relative importance and can be used to guide their attention.

I don't think the ordering was particularly good, but I guess it works?

> relative importance

Seems a bit fanciful for independent pieces of reference documentation.

-----


Perhaps it may be helpful (for the TOC) to start the section names with `lib.${name}`, or just `${name}`:
