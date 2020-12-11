From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 11 Dec 2020 05:47:54 +0000
Message-ID: <89775.c742985419@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-742985419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably changelog the removals, which were done because Google has removed them from their repo XML, so they don't show up in Android Studio:
> 
>     * ~includeDocs~
> 
>     * ~lldbVersions~
> 
> 
> Alternatively, if someone can point to a reason why we should maintain these, let me know.

Sounds good to me. I would test this one more time when you also included this in changelogs and than merge it.
