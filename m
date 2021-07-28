From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the -a param to the docs
Date: Wed, 28 Jul 2021 16:46:39 +0000
Message-ID: <126001.c888460818@nixpkgs.nixlore.dev>
In-Reply-To: <126001@nixpkgs.nixlore.dev>
References: <126001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126001#issuecomment-888460818
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel particularly qualified to review this. Is it really the case that we want to have patches of binary files in nixpkgs? It seems like it would be really hard to review that the patch is doing the right thing. Why not build from source and use a source patch?
