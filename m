From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 1.16.5r457 -> 1.16.5r484
Date: Tue, 23 Feb 2021 20:55:02 +0000
Message-ID: <113536.c784505485@nixpkgs.nixlore.dev>
In-Reply-To: <113536@nixpkgs.nixlore.dev>
References: <113536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113536#issuecomment-784505485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This software is very fast updating. Because I personally use it, I've been bumping the package daily. I hope this isn't extending the merge time because it looks like I'm pushing more changes, all I'm doing is updating to the latest jar. There is no slower updating "stable", and most users will want the latest build, so tracking it in nixpkgs seems reasonable.
> 
> Should I continue to push the latest version and update the PR title? or should I make new PRs maybe weekly?

You can also update less frequently, I don't think they do have that many relevant changes.

> 
> Maybe a better long term solution would be to replace papermc with some sort of launcher that fetches the latest jar, I've only been maintaining this in it's current form because it was written this way from the start.
