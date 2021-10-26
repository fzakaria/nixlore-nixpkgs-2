From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Tue, 26 Oct 2021 04:01:16 +0000
Message-ID: <142901.c951536677@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-951536677
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work with ld.bfd at all? Wow.

I suppose we could just make `lldClang` again?
