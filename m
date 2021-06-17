From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terraform cleanup
Date: Thu, 17 Jun 2021 15:32:00 +0000
Message-ID: <126919.c863340501@nixpkgs.nixlore.dev>
In-Reply-To: <126919@nixpkgs.nixlore.dev>
References: <126919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126919#issuecomment-863340501
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels a bit premature - Especially as not all organizations have been able to move to 0.15 yet - I think we probably should give this a couple of months rather than dropping this - especially as keeping a terraform version in an overlay is _somewhat_ annoying.
> 
> (I know I'm not the only person who now wouldn't be able to update their primary system for a little while due to this change, which is quite unfortunate).

I agree. Can we change the default but leave older versions until next release?
