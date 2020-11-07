From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdirsyncer: deprecate vdirsyncerStable
Date: Sat, 07 Nov 2020 16:27:23 +0000
Message-ID: <103073.c723465649@nixpkgs.nixlore.dev>
In-Reply-To: <103073@nixpkgs.nixlore.dev>
References: <103073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103073#issuecomment-723465649
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the feedback, but I am not getting those errors.
When I run ``nix-env -f $NIXPKGS -iA khal``, I *do* get ``build succeeded, 7 warnings.``, but I don't get those make errors.

Both ``vdirsyncer sync`` and ``khal list -o`` work as expected here.

How did you install khal?
