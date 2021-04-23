From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.5 -> 1.6
Date: Fri, 23 Apr 2021 15:45:33 +0000
Message-ID: <120180.c825747452@nixpkgs.nixlore.dev>
In-Reply-To: <120180@nixpkgs.nixlore.dev>
References: <120180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120180#issuecomment-825747452
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc: @ryanorendorff
> 
> Looks fine to me but as it touches @ryanorendorff's package I will give him at least a day to review as well. If they don't respond or approve you can ping me for a merge.
> 
> (if this is particularly urgent please explain why)

@kevincox I think you can merge this. All I did is version bump to v0.3 which was released by @ryanorendorff (https://github.com/ryanorendorff/functional-linear-algebra/releases/tag/v0.3).

Agda libraries often need to be updated in sync to be compatible.
