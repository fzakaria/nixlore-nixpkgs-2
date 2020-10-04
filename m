From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 04 Oct 2020 16:05:33 +0000
Message-ID: <99516.c703277035@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-703277035
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh staging - I didn't notice that. :+1: 

I'm looking at something that will be safely backportable to 20.09 though, and I'm not sure how people will feel about a significant compiler-wrapper change.
