From: "thomasheartman" <thomasheartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a custom emacs executable for the exwm.nix service
Date: Tue, 05 Jan 2021 08:25:43 +0000
Message-ID: <99424.c754485599@nixpkgs.nixlore.dev>
In-Reply-To: <99424@nixpkgs.nixlore.dev>
References: <99424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99424#issuecomment-754485599
X-GitHub-Login: thomasheartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm the author of the thread (and the post) that mentioned this issue on NixOS Discourse. In short, I was looking for a way to use Gcc Emacs from the Emacs overlay instead of the regular pkgs.emacs. I was advised that it may be a good thing to open a PR for, so I thought I'd go look for similar issues first. 

Are there any current plans to do anything with this? @leungbk, did you get anywhere after posting this issue? I thought I'd try and create a derivation that serves this purpose for my own use at least, but would be happy to try and work on a solution that could be brought into nixpkgs instead if that's desirable.
