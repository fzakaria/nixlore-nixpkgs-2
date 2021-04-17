From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Sat, 17 Apr 2021 15:09:13 +0000
Message-ID: <119672.c821837679@nixpkgs.nixlore.dev>
In-Reply-To: <119672@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#issuecomment-821837679
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have left a few initial comments on your service that I hope you find useful.
> 
> After a very quick look at this software I'm almost left wondering why this isn't just a library as opposed to a web service... but I guess it can be more useful to a larger audience this way 🤷‍♂️ 

Thanks for the review! I'll followup sometime this weekend.

Also, duckling is primarily a library, but it provides a webserver so that people who aren't haskell users can easily leverage it.
