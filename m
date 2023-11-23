From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: firefox-wayland
Date: Thu, 23 Nov 2023 14:36:29 +0000
Message-ID: <252161.c1824540621@nixpkgs.nixlore.dev>
In-Reply-To: <252161@nixpkgs.nixlore.dev>
References: <252161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252161#issuecomment-1824540621
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://www.mozilla.org/en-US/firefox/121.0beta/releasenotes/
> 
> > On Linux, Firefox now defaults to the Wayland compositor when available instead of XWayland.
> 
> #269244 - firefox-{beta,devedition}-unwrapped: 120.0b9 -> 121.0b2

Isn't the same thing, I mean to build firefox without xorg dependencies leading to fewer dependencies. But it is nice that they're finally defaulting to Wayland lol
