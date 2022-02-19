From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Sat, 19 Feb 2022 13:33:23 +0000
Message-ID: <159973.c1046019878@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1046019878
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @sjau ran into issues because they didn't set ownership/permissions accordingly.
> 
> You see the permissions. What's wrong with those?

I think I made a bad assumption here. Thanks for your detective work on this.


> I suspect that path is still somewhere else hardcoded for file creation.

@pinpox any guesses on that?
