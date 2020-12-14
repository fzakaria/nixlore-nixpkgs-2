From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Mon, 14 Dec 2020 20:15:24 +0000
Message-ID: <106888.c744684121@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-744684121
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing I delete the pull request and open a new one with the changes, or can I simply add another commit to the existing pull request?
Also, do you have the authority to merge this when you're satisfied, or does someone "higher ranked" have to do that?

You should be able to just push another commit to `NomisIV:master` and it will show up here.
As for me, I'm totally new to contributing as well, but the maintainers are pretty responsive so it shouldn't take too long for them to come by and take a look at it. You might want to @mention or request a review from the package [maintainers](https://github.com/NixOS/nixpkgs/blob/8b41a83a355ddf0f0cc2d289f1ab05e07c343b98/pkgs/applications/misc/blender/default.nix#L158), but I don't know how necessary that is.
Worst case, if a week or so goes by with no activity there's a [thread](https://discourse.nixos.org/t/prs-ready-for-review/3032/405) on the NixOS Discourse where you can post PRs that haven't received any attention, but someone should hopefully come by before then.
