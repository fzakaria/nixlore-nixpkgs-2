From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 13:55:42 +0000
Message-ID: <171929.c1120214174@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120214174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides, what's the point of having a compile-time option in that case? A compile-time flag to set the default value of a runtime option? Really? I can't think of any other examples of those anywhere in nixpkgs... I'd be shocked if there were any of them in packages as widely-used as a web browser.

To make it a preference that is still user-overridable without having to recompile. This is all about user choice!

I have other duties to attend to, so I'll reply to other comments later.
