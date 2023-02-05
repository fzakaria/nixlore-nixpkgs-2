From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.azure-*: update
Date: Sun, 05 Feb 2023 15:10:07 +0000
Message-ID: <211553.c1418021289@nixpkgs.nixlore.dev>
In-Reply-To: <211553@nixpkgs.nixlore.dev>
References: <211553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211553#issuecomment-1418021289
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All failures are unrelated to this pr.
> 
>     * dvc:
>       dependency failure on dvc-data
>     * dvc-with-remotes
>       dependency failure on dvc-data

#214755

>     * python310Packages.dalle-mini
>       dependency failure on flax

#214758

>     * python310Packages.gensim
>       missing dependeny FuzzyTM
> 
>     * python311Packages.gensim
>       longintrepr.h: No such file or directory

#214753

>     * python311Packages.parsedmarc
>       dependency failure on fastapi

#214766
