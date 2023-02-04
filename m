From: "TheZombie1999" <TheZombie1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Sat, 04 Feb 2023 18:04:04 +0000
Message-ID: <192465.c1416814113@nixpkgs.nixlore.dev>
In-Reply-To: <192465@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#issuecomment-1416814113
X-GitHub-Login: TheZombie1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I added the relevant meta attributes and updated the package to the newest version.

I am currently struggling with the squashing because I have never done this before and don't know how to deal with 
my unnecessary merging of nixpkgs into my fork.

The other problem that I have is that I get some formatting errors. I tried to run nixpkgs-fmt on the two relevant files.

I seemed to have worked on the upscaly/default.nix file, but not on the all-packges file. 

The issue is that it changes a lot of things that I have never touched. 

Is this really the right way to format nix-pkgs ? 

I am wondering whether it would be better to just make a new fork.
