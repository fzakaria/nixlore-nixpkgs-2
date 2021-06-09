From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: needs networkmanager to avoid crash for some users
Date: Wed, 09 Jun 2021 17:39:39 +0000
Message-ID: <126381.c857899961@nixpkgs.nixlore.dev>
In-Reply-To: <126381@nixpkgs.nixlore.dev>
References: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381#issuecomment-857899961
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use network manager by default, so I guess that was why this was working for me.

I use it as well so I have no idea why it didn't work before

~~Supposedly, according to  libnm is in the steam runtime but for some users it isn't being picked up (same with pipewire in #124308)~~

Nevermind, you seem to have found that out
