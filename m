From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 15:30:26 +0000
Message-ID: <161812.c1050954316@nixpkgs.nixlore.dev>
In-Reply-To: <161812@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#issuecomment-1050954316
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's better to do this in the nix-static package in the nix flake? Because that's what we release.

I'm happy to do it both ways. I noticed that the package definitions have diverged quite a bit between both repos. Maybe it makes sense to merge them again?
