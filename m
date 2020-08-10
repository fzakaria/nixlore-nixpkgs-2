From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Mon, 10 Aug 2020 16:01:30 +0000
Message-ID: <95089.c671442679@nixpkgs.nixlore.dev>
In-Reply-To: <95089@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#issuecomment-671442679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out, you're absolutely right! In fact, I already removed obsolete sunrpc patches that aren't needed anymore because of one of those flags being removed :+1: 

@vcunat btw, can you add a new Hydra jobset for this, please? :)
