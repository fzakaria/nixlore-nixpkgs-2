From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 00:11:21 +0000
Message-ID: <91930.c671118593@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671118593
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a feeling it won't play nicely with Nix

Are you concerned about MKL.jl specifically or all packages that use BinaryBuilder?  There are a lot of them.  More on this at https://julialang.org/blog/2019/11/artifacts/
