From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjump: 1.3.1 -> 1.15
Date: Sat, 01 Aug 2020 08:09:09 +0000
Message-ID: <94405.c667492821@nixpkgs.nixlore.dev>
In-Reply-To: <94405@nixpkgs.nixlore.dev>
References: <94405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94405#issuecomment-667492821
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @das-g, I don't use this software myself so I can't very well test if everything works. I just know the basics work like drawing the UI.

~~I've only yet used OpenJump to display data. So if you've drawn in it (i.e. created new data or edited existing one) you've done more with it than I ever have.~~

Edit: Sorry, I've misread. I see now that you wrote about "drawing the _UI_", so I assume you mean just getting the UI to display.

> Would you be so friendly as to test whether this solves your problems and doesn't create new ones?

This PR does indeed solve #38452: With this change OpenJump can be launched without the user having to care how to provide a JRE to it. :+1:
