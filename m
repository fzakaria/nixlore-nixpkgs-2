From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:46:02 +0000
Message-ID: <91460.c649551078@nixpkgs.nixlore.dev>
In-Reply-To: <91460@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#issuecomment-649551078
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added some suggested changes. Tests fail here as well, but there was an upstream issue for that:
> 
> 
> 
> https://github.com/imsnif/diskonaut/issues/42
> 
> 
> 
> Until the next release, you can [fetchpatch](https://nixos.org/nixpkgs/manual/#sec-patches) this patch:
> 
> 
> 
> https://github.com/imsnif/diskonaut/commit/e94f9b942d8928b7993351a4109cfcef03055d2f.diff
> 
> 
> 
> It would also be good to add a comment above the patch with a reference to [the PR](https://github.com/imsnif/diskonaut/pull/43) saying that it can be removed after the next version bump.

Sounds good, didn’t see check the issues first. 

And also forgot/missed that version change (I swear I changed it already). Whoops. 

Thanks!
