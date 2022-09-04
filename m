From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk/meta.nix: add powerpc64le-linux to platforms
Date: Sun, 04 Sep 2022 20:55:40 +0000
Message-ID: <180032.c1236413768@nixpkgs.nixlore.dev>
In-Reply-To: <180032@nixpkgs.nixlore.dev>
References: <180032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180032#issuecomment-1236413768
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Actually I'm unsure how to validate.

I can give you a login on one of my Talos2 machines if you like.  I didn't see an ssh or gpg key for you in `maintainers/maintainer-list.nix`.

> Can you paste compiled binary output?

Sure, let me rebase this to latest `master` and do a build at exactly the commit-to-be-merged.  I'll paste the build log here when it's done.  Do you want the `.nar` as well?
