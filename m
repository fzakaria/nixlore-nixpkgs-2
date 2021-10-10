From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pylint: 2.10.2 -> 2.11.1
Date: Sun, 10 Oct 2021 21:57:04 +0000
Message-ID: <141107.c939559192@nixpkgs.nixlore.dev>
In-Reply-To: <141107@nixpkgs.nixlore.dev>
References: <141107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141107#issuecomment-939559192
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ nom-build -A python3Packages.spyder
> error: python-language-server-0.36.2 not supported for interpreter python3.9
> ```
> 
> Pretty sure python-language-server still does not support python3.9 (and jedi 18.0), so the situation is bad.

I was fixing it for Python 3.8.
