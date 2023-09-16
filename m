From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sat, 16 Sep 2023 14:13:29 +0000
Message-ID: <254328.c1722239021@nixpkgs.nixlore.dev>
In-Reply-To: <254328@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#issuecomment-1722239021
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fill that this patch will ever be merged, because there are 4 peoples in the review and I don't see if anybody would like to test it.

@dotlambda Is it possible to rewrite or drop things you don't like in install phase, so it could be finally merged?

It's kinda strange for me that the proposed thing is now blocking from the merge. If we choose rewriting, how the install phase should look like? Do we need *.patch files instead of 'sed' command invocation?
