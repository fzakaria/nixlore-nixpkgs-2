From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 10:23:02 +0000
Message-ID: <98813.c699475608@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699475608
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think I'll finally work on a comparison blog post for all those approaches that I used in the past. There are always a few trade offs to make.
> 
> That would be really nice!

The nixpkgs manual is also quite outdated when it comes to comparing approaches. E.g., it still suggest Carnix for `buildRustCrate`. As far as I can see, Carnix is not actively maintained anymore.
