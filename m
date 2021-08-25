From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Populate group members option
Date: Wed, 25 Aug 2021 18:16:58 +0000
Message-ID: <132836.c905765319@nixpkgs.nixlore.dev>
In-Reply-To: <132836@nixpkgs.nixlore.dev>
References: <132836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132836#issuecomment-905765319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go ahead and merge this, I tested this in a VM, also making sure that if there's a duplicate entry in `members` it's not a problem.
