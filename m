From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-bin: 1.7.0 -> 1.7.1
Date: Fri, 11 Dec 2020 05:57:26 +0000
Message-ID: <106585.c742988959@nixpkgs.nixlore.dev>
In-Reply-To: <106585@nixpkgs.nixlore.dev>
References: <106585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106585#issuecomment-742988959
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the commit should be
> 
> ```
> python3Packages.pytorch-bin: 1.7.0 -> 1.7.1
> ```
> 
> (the `-bin` is missing)

Thanks! I first wanted to do both the regular and -bin variants in one PR, but then decided to do two PRs, but forgot to give this one the appropriate message.
