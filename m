From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 23 Oct 2023 11:21:29 +0000
Message-ID: <255998.c1774977438@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1774977438
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with you. With the 23.11 release coming in a month and a half, there doesn't seem to be much time left for downstream package maintenance. I have not yet checked all the patches submitted in this PR, but we need to do at least two things to merge.
> 
>     1. mark as broken on darwin
> 
>     2. clean up the commits

Did that. I put everything in a single commit. Please inform me if there should be more detail.
