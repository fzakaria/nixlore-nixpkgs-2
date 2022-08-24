From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Build emacs packages on Hydra
Date: Wed, 24 Aug 2022 12:47:24 +0000
Message-ID: <188110.c1225676506@nixpkgs.nixlore.dev>
In-Reply-To: <188110@nixpkgs.nixlore.dev>
References: <188110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1225676506
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > These types of comments are not helpful at all and only serve to add noise.
> 
> I'm sorry I'm running automated builds on PRs on my rig but the portion of PRs where this appears to be annoying is higher than I thought so I'll quit doing it for now.

It's OK, I understand you're just trying to help out :)

In this particular case we've been running builds for _years_ over at https://hydra.nix-community.org/project/emacs-overlay so we're well aware of roughly what's broken and why.

This PR is mostly a policy change and less about figuring out which Emacs packages are broken.
