From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sat, 01 May 2021 17:11:26 +0000
Message-ID: <121407.c830663638@nixpkgs.nixlore.dev>
In-Reply-To: <121407@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#issuecomment-830663638
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks very good to me.

I am not enough of an expert to judge if this actually does exactly what we want on hydra. But I’ll get we will figure that out.

I like the mergeable job a lot. My suggestion would be to add the top-level package haskell-language-server in there.
