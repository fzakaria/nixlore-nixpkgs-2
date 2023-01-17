From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poetry-dynamic-versioning: fix build after last version bump
Date: Tue, 17 Jan 2023 18:25:58 +0000
Message-ID: <211155.c1385848258@nixpkgs.nixlore.dev>
In-Reply-To: <211155@nixpkgs.nixlore.dev>
References: <211155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211155#issuecomment-1385848258
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 211155` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
> 2 packages failed to build:
> 2 packages built:

Oops I think I mucked up my nixpkgs-review I guess since I got 4 successes (seems it used pre-staging-next-merge checkout?)

I'm testing fixes for `python310Packages.ibis-framework` and `python311Packages.ibis-framework` locally and hopefully it will work once #211015 and #210914 also land on master
