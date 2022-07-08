From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shell updates
Date: Fri, 08 Jul 2022 01:14:25 +0000
Message-ID: <180418.c1178427690@nixpkgs.nixlore.dev>
In-Reply-To: <180418@nixpkgs.nixlore.dev>
References: <180418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180418#issuecomment-1178427690
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I miss the reason to change this from a recursive set to the function used.

Explained above.

> It doesn't look as nice and I cannot see why it's needed specifically. Also I don't think it's a very common pattern.

I believe it is as nice as it gets, and also it is not common because its support was added recently.

> Please amend the commit message with a reasoning or revert the change back to using a recursive set.

https://github.com/NixOS/nixpkgs/pull/119942
