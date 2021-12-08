From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: move to nodejs-14_x, regenerate
Date: Wed, 08 Dec 2021 06:11:09 +0000
Message-ID: <149120.c988529312@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120#issuecomment-988529312
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please cherry-pick into this PR.
> 
> The build is already broken on master, so it would be better to create a separate PR.

Does it? I checked 5753b8915228b2e09e41743fe12a942c7ccce70f and `vscode-extensions.matklad.rust-analyzer` is even available from cache.
