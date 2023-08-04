From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Fri, 04 Aug 2023 03:41:43 +0000
Message-ID: <246448.c1664926806@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1664926806
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, Pex 2.1.141 should fix. Please let me know either way @phaer:
> 
>     * https://pypi.org/project/pex/2.1.141/
> 
>     * https://github.com/pantsbuild/pex/releases/tag/v2.1.141

I've tested a build against your tag and that works just fine on NixOS (with sandboxing enabled).
