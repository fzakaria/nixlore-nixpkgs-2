From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 20 May 2022 00:30:45 +0000
Message-ID: <173568.c1132324732@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132324732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then it's either gone or mapped into the inner value.

I really have no idea what you're getting at here.

Could you please provide a simpler example that doesn't involve the entire NixOS module system?  Or explain why the problem isn't in the NixOS module system?

As I mentioned in the comment at the top of this PR, if somebody can explain to me why types aren't types I'll change this PR to add just a comment explaining the situation.  But at the moment I am totally failing to understand why nix types aren't nix types.  So I would not know how to even begin writing that comment.  Can you point me to some section of the nix language specification that I should re-read?
