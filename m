From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.langcodes: 2.1.0 -> 3.1.0
Date: Thu, 11 Mar 2021 13:42:00 +0000
Message-ID: <115783.c796743715@nixpkgs.nixlore.dev>
In-Reply-To: <115783@nixpkgs.nixlore.dev>
References: <115783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115783#issuecomment-796743715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> technically not new failures, but should be addressed:
> 
> ```
> 3 packages failed to build:
> python38Packages.wordfreq python39Packages.langcodes python39Packages.wordfreq
> 
> 1 package built:
> python38Packages.langcodes
> ```

This should be fixed once https://github.com/NixOS/nixpkgs/pull/112993 and https://github.com/NixOS/nixpkgs/pull/115932 are merged.
