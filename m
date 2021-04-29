From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 22:08:09 +0000
Message-ID: <116365.c829627612@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-829627612
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good work! Sorry for being a bit unresponsive.
> 
> I left a few post-merge comments. No big issues though. I hope we can update to a released version before the branch-off. That seems likely with the current [schedule](https://discourse.nixos.org/t/21-05-release-schedule/12528).

Thanks for the review and for the comments! Next time I do a Sage PR I will add the `pynac` comment and change the Singular forum URL at least.

I also hope we can update to the final release before the branch-off. But if it doesn't work out we can always backport the update to 21.05, since Sage probably won't change much.
