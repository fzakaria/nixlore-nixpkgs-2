From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senv: 0.5.0 -> 0.7.0
Date: Fri, 10 Sep 2021 14:05:23 +0000
Message-ID: <135282.r751437928@nixpkgs.nixlore.dev>
In-Reply-To: <135282@nixpkgs.nixlore.dev>
References: <135282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135282#pullrequestreview-751437928
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested basic functionality (see screenshot below), it works (sorry due to Internet connection reasons I cannot help test building this but directly fetched the binary from cachix instead), however I wonder if there are really any changes between 0.5.0 and 0.7.0 (see comments below).

I also don't understand the changelog https://github.com/SpectralOps/senv/releases

> v0.7.0
> b991b0c blank for release
>
> v0.5.0
> be01f59 bump
>
> v0.3.0
> 800387f hello, senv

However, the assets they provided in each release (`senv_0.7.0_Linux_x86_64.tar.gz` for example, with a binary file inside which is not used here) are updated, and I am not sure now.

Ping package maintainer for some input: @SuperSandro2000

https://user-images.githubusercontent.com/20080233/132864056-e2417176-b36c-4b95-ab6c-b9e92a3668d7.png
