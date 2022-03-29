From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix cross-compilation
Date: Tue, 29 Mar 2022 10:07:28 +0000
Message-ID: <166199.c1081683243@nixpkgs.nixlore.dev>
In-Reply-To: <166199@nixpkgs.nixlore.dev>
References: <166199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166199#issuecomment-1081683243
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > even if it build, we can not build packages that depends on it.
> 
> We can. I am about to submit the patch that makes gtk3 cross-compile.
> 
> Stay tuned. It's worth it.

Some previous work on cross compiling gtk3 is at https://github.com/NixOS/nixpkgs/pull/148618, hope it helps.
