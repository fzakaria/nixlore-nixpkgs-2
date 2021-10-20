From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 20 Oct 2021 00:29:04 +0000
Message-ID: <142171.c947207012@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-947207012
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fork doesn't seem to have any commits that are not already available on upstream's `next` branch: ![2021-10-19_12-12-29-screenshot](https://user-images.githubusercontent.com/844343/137939650-7d7ef38f-2ba4-4955-8073-147af62fc67d.png)
> 
> If the idea is to have a another package just to get this feature, wouldn't it be better to have a `picom-next` package using upstream's `next` branch as source instead? I really don't see much value in packaging this fork as-is.

I agree, a picom-next is more fitting since picom-tryone isn't updated very often
