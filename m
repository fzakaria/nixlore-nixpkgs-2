From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove package names from prefix of descriptions
Date: Mon, 26 Oct 2020 05:55:15 +0000
Message-ID: <101733.c716321934@nixpkgs.nixlore.dev>
In-Reply-To: <101733@nixpkgs.nixlore.dev>
References: <101733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101733#issuecomment-716321934
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some things that may need to be clarified in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) if we want to be consistent across tens of thousands of packages;
> 
>     * Some descriptions start with definite/indefinite articles (i.e. "a" or "the") or none at all
> 
>     * Some descriptions consist of more than one independent clause, make it a rule to move into `longDescription`?
> 
>     * Maintaining neutrality in descriptions, I saw phrases such as "very simple" tool or "highly addictive" game

Hmm, agreed in general. 

I think the intent is, "does it concisely describe the package". There's a little bit of "literary freedom", but I wouldn't want to be pedantic to the point of dissuading potential contributors.
